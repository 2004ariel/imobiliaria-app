package com.example.demo.controllers;

import java.math.BigDecimal;
import java.net.URI;
import java.text.NumberFormat;
import java.util.Locale;
import java.util.Map;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.support.ServletUriComponentsBuilder;

import com.example.demo.dtos.SaberMaisDTO;
import com.example.demo.exceptions.RegraNegocioException;
import com.example.demo.models.ImovelModel;
import com.example.demo.models.StatusImovel;
import com.example.demo.services.EmailService;
import com.example.demo.services.ImovelService;

@RestController
@RequestMapping(value = "/imoveis")
public class ImovelController {

    private final ImovelService service;
    private final EmailService emailService;

    private static final Logger log = LoggerFactory.getLogger(ImovelController.class);

    // para onde vai o "saber mais" (no sandbox do Mailgun precisa ser destinatário autorizado)
    @Value("${imobiliaria.email.contato}")
    private String emailContato;

    public ImovelController(ImovelService service, EmailService emailService) {
        this.service = service;
        this.emailService = emailService;
    }

    // vitrine pública: /imoveis?page=0&size=9&sort=precoVenda,asc&finalidade=VENDA&bairroId=1&precoMin=100000
    // admin usa também ?status=DISPONIVEL
    @GetMapping
    public ResponseEntity<Page<ImovelModel>> getAll(
            @RequestParam(required = false) StatusImovel status,
            @RequestParam(required = false) String finalidade,
            @RequestParam(required = false) Integer tipoId,
            @RequestParam(required = false) Integer bairroId,
            @RequestParam(required = false) Integer dormitorios,
            @RequestParam(required = false) BigDecimal precoMin,
            @RequestParam(required = false) BigDecimal precoMax,
            Pageable pageable) {
        return ResponseEntity.ok(service.buscarVitrine(
            status, finalidade, tipoId, bairroId, dormitorios, precoMin, precoMax, pageable));
    }

    @GetMapping(value = "/{id}")
    public ResponseEntity<ImovelModel> find(@PathVariable Integer id) {
        ImovelModel model = service.find(id);
        if (model == null) {
            return ResponseEntity.notFound().build();
        }
        return ResponseEntity.ok(model);
    }

    @PostMapping
    public ResponseEntity<Void> insert(@RequestBody ImovelModel model) {
        model = service.insert(model);
        URI uri = ServletUriComponentsBuilder
            .fromCurrentRequest().path("/{id}")
            .buildAndExpand(model.getId()).toUri();
        return ResponseEntity.created(uri).build();
    }

    @PutMapping(value = "/{id}")
    public ResponseEntity<Void> update(@RequestBody ImovelModel model, @PathVariable Integer id) {
        model.setId(id);
        if (service.update(model) == null) {
            return ResponseEntity.notFound().build();
        }
        return ResponseEntity.noContent().build();
    }

    // só ADMIN (ajuste manual); no fluxo normal o status muda pelas ofertas/contratos.
    // body {"status": "VENDIDO"}; valor fora do enum -> 400
    @PatchMapping(value = "/{id}/status")
    public ResponseEntity<Void> updateStatus(@PathVariable Integer id, @RequestBody Map<String, StatusImovel> body) {
        if (body.get("status") == null) {
            return ResponseEntity.badRequest().build();
        }
        if (service.updateStatus(id, body.get("status")) == null) {
            return ResponseEntity.notFound().build();
        }
        return ResponseEntity.noContent().build();
    }

    @DeleteMapping(value = "/{id}")
    public ResponseEntity<Void> delete(@PathVariable Integer id) {
        service.delete(id);
        return ResponseEntity.noContent().build();
    }

    // visitante quer saber mais sobre o imóvel -> e-mail para a imobiliária (Reply-To = visitante)
    @PostMapping(value = "/sabermais/{id}")
    public ResponseEntity<String> saberMais(@PathVariable Integer id, @RequestBody SaberMaisDTO dto) {
        ImovelModel imovel = service.find(id);
        if (imovel == null) {
            return ResponseEntity.notFound().build();
        }
        if (vazio(dto.getNome()) || vazio(dto.getMensagem())) {
            throw new RegraNegocioException(HttpStatus.BAD_REQUEST, "Informe o nome e a mensagem.");
        }
        if (vazio(dto.getEmail()) || !dto.getEmail().trim().matches("^[^@\\s]+@[^@\\s]+\\.[^@\\s]+$")) {
            throw new RegraNegocioException(HttpStatus.BAD_REQUEST, "Informe um e-mail válido.");
        }

        try {
            emailService.enviarEmailComTemplate(
                emailContato,
                dto.getEmail().trim(),
                assuntoContato(imovel),
                "email/sabermais",
                Map.of("cliente", dto, "imovel", imovel));
        } catch (Exception e) {
            log.warn("Falha ao enviar o contato do imóvel {}: {}", id, e.getMessage());
            throw new RegraNegocioException(HttpStatus.SERVICE_UNAVAILABLE,
                "Não foi possível enviar sua mensagem agora. Tente novamente mais tarde.");
        }
        return ResponseEntity.ok("Enviado");
    }

    // "Interesse no imóvel #12 - Casa em Centro - R$ 450.000,00" (aluguel: o valor mensal)
    private String assuntoContato(ImovelModel imovel) {
        String tipo = imovel.getTipoImovel() != null ? imovel.getTipoImovel().getNome() : "Imóvel";
        String bairro = imovel.getBairro() != null ? imovel.getBairro().getNome() : "bairro não informado";
        boolean aluguel = "ALUGUEL".equalsIgnoreCase(imovel.getFinalidade());
        BigDecimal preco = aluguel ? imovel.getPrecoAluguel()
            : (imovel.getPrecoVenda() != null ? imovel.getPrecoVenda() : imovel.getPrecoAluguel());

        NumberFormat formato = NumberFormat.getNumberInstance(Locale.forLanguageTag("pt-BR"));
        formato.setMinimumFractionDigits(2);
        formato.setMaximumFractionDigits(2);
        String valor = preco != null ? "R$ " + formato.format(preco) : "valor sob consulta";

        return "Interesse no imóvel #" + imovel.getId() + " - " + tipo + " em " + bairro + " - " + valor;
    }

    private boolean vazio(String texto) {
        return texto == null || texto.isBlank();
    }
}
