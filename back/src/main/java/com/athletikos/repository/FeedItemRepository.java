package com.athletikos.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.athletikos.model.FeedItem;

@Repository
public interface FeedItemRepository extends JpaRepository<FeedItem, Long> {
}