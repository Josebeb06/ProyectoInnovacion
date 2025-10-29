package com.athletikos.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.athletikos.model.FeedItem;

public interface FeedRepository extends JpaRepository<FeedItem, Long> {
}
