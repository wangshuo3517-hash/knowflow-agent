package com.knowflow.backend.module.knowledge.service;

import com.knowflow.backend.common.exception.BusinessException;
import com.knowflow.backend.module.knowledge.domain.KnowledgeBase;
import com.knowflow.backend.module.knowledge.domain.KnowledgeBaseStatus;
import com.knowflow.backend.module.knowledge.dto.CreateKnowledgeBaseRequest;
import com.knowflow.backend.module.knowledge.dto.KnowledgeBaseResponse;
import com.knowflow.backend.module.knowledge.dto.UpdateKnowledgeBaseRequest;
import com.knowflow.backend.module.knowledge.repository.KnowledgeBaseRepository;
import java.util.List;
import java.util.stream.Collectors;
import org.springframework.stereotype.Service;

@Service
public class KnowledgeBaseService {

    private static final String NOT_FOUND_MESSAGE = "知识库不存在";

    private final KnowledgeBaseRepository knowledgeBaseRepository;

    public KnowledgeBaseService(KnowledgeBaseRepository knowledgeBaseRepository) {
        this.knowledgeBaseRepository = knowledgeBaseRepository;
    }

    public List<KnowledgeBaseResponse> listKnowledgeBases() {
        return knowledgeBaseRepository.findAll()
                .stream()
                .map(KnowledgeBaseResponse::from)
                .collect(Collectors.toList());
    }

    public KnowledgeBaseResponse createKnowledgeBase(CreateKnowledgeBaseRequest request) {
        Long ownerId = request.getOwnerId() == null ? 1L : request.getOwnerId();
        KnowledgeBase knowledgeBase = new KnowledgeBase();
        knowledgeBase.setName(request.getName());
        knowledgeBase.setDescription(request.getDescription());
        knowledgeBase.setOwnerId(ownerId);
        knowledgeBase.setStatus(KnowledgeBaseStatus.ACTIVE);
        return KnowledgeBaseResponse.from(knowledgeBaseRepository.save(knowledgeBase));
    }

    public KnowledgeBaseResponse getKnowledgeBase(Long id) {
        return KnowledgeBaseResponse.from(findKnowledgeBase(id));
    }

    public KnowledgeBaseResponse updateKnowledgeBase(Long id, UpdateKnowledgeBaseRequest request) {
        KnowledgeBase knowledgeBase = findKnowledgeBase(id);
        knowledgeBase.setName(request.getName());
        knowledgeBase.setDescription(request.getDescription());
        return KnowledgeBaseResponse.from(knowledgeBaseRepository.save(knowledgeBase));
    }

    public void deleteKnowledgeBase(Long id) {
        findKnowledgeBase(id);
        knowledgeBaseRepository.deleteById(id);
    }

    private KnowledgeBase findKnowledgeBase(Long id) {
        return knowledgeBaseRepository.findById(id)
                .orElseThrow(() -> new BusinessException(404, NOT_FOUND_MESSAGE));
    }
}
