package com.knowflow.backend.module.knowledge.repository;

import com.knowflow.backend.module.knowledge.domain.KnowledgeBase;
import java.util.List;
import java.util.Optional;

public interface KnowledgeBaseRepository {

    List<KnowledgeBase> findAll();

    Optional<KnowledgeBase> findById(Long id);

    KnowledgeBase save(KnowledgeBase knowledgeBase);

    void deleteById(Long id);
}
