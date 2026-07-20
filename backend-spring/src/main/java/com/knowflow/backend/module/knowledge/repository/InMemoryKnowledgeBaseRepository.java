package com.knowflow.backend.module.knowledge.repository;

import com.knowflow.backend.module.knowledge.domain.KnowledgeBase;
import com.knowflow.backend.module.knowledge.domain.KnowledgeBaseStatus;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.atomic.AtomicLong;
import org.springframework.stereotype.Repository;

@Repository
public class InMemoryKnowledgeBaseRepository implements KnowledgeBaseRepository {

    private final AtomicLong idGenerator = new AtomicLong(1);
    private final Map<Long, KnowledgeBase> storage = new ConcurrentHashMap<>();

    public InMemoryKnowledgeBaseRepository() {
        save(new KnowledgeBase(null, "售后服务知识库", "用于保存退换货、维修、质保等售后知识",
                1L, KnowledgeBaseStatus.ACTIVE, null, null));
    }

    @Override
    public List<KnowledgeBase> findAll() {
        List<KnowledgeBase> knowledgeBases = new ArrayList<>(storage.values());
        knowledgeBases.sort(Comparator.comparing(KnowledgeBase::getId));
        return knowledgeBases;
    }

    @Override
    public Optional<KnowledgeBase> findById(Long id) {
        return Optional.ofNullable(storage.get(id));
    }

    @Override
    public KnowledgeBase save(KnowledgeBase knowledgeBase) {
        LocalDateTime now = LocalDateTime.now();
        if (knowledgeBase.getId() == null) {
            knowledgeBase.setId(idGenerator.getAndIncrement());
            knowledgeBase.setCreatedAt(now);
        }
        knowledgeBase.setUpdatedAt(now);
        storage.put(knowledgeBase.getId(), knowledgeBase);
        return knowledgeBase;
    }

    @Override
    public void deleteById(Long id) {
        storage.remove(id);
    }
}
