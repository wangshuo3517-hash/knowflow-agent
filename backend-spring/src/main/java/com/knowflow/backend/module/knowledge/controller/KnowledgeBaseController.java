package com.knowflow.backend.module.knowledge.controller;

import com.knowflow.backend.common.api.ApiResponse;
import com.knowflow.backend.module.knowledge.dto.CreateKnowledgeBaseRequest;
import com.knowflow.backend.module.knowledge.dto.KnowledgeBaseResponse;
import com.knowflow.backend.module.knowledge.dto.UpdateKnowledgeBaseRequest;
import com.knowflow.backend.module.knowledge.service.KnowledgeBaseService;
import java.util.List;
import javax.validation.Valid;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/knowledge-bases")
public class KnowledgeBaseController {

    private final KnowledgeBaseService knowledgeBaseService;

    public KnowledgeBaseController(KnowledgeBaseService knowledgeBaseService) {
        this.knowledgeBaseService = knowledgeBaseService;
    }

    @GetMapping
    public ApiResponse<List<KnowledgeBaseResponse>> listKnowledgeBases() {
        return ApiResponse.success(knowledgeBaseService.listKnowledgeBases());
    }

    @PostMapping
    public ApiResponse<KnowledgeBaseResponse> createKnowledgeBase(
            @Valid @RequestBody CreateKnowledgeBaseRequest request) {
        return ApiResponse.success("created", knowledgeBaseService.createKnowledgeBase(request));
    }

    @GetMapping("/{id}")
    public ApiResponse<KnowledgeBaseResponse> getKnowledgeBase(@PathVariable Long id) {
        return ApiResponse.success(knowledgeBaseService.getKnowledgeBase(id));
    }

    @PutMapping("/{id}")
    public ApiResponse<KnowledgeBaseResponse> updateKnowledgeBase(
            @PathVariable Long id,
            @Valid @RequestBody UpdateKnowledgeBaseRequest request) {
        return ApiResponse.success("updated", knowledgeBaseService.updateKnowledgeBase(id, request));
    }

    @DeleteMapping("/{id}")
    public ApiResponse<Void> deleteKnowledgeBase(@PathVariable Long id) {
        knowledgeBaseService.deleteKnowledgeBase(id);
        return ApiResponse.success("deleted", null);
    }
}
