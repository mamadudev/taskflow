package com.mamadou.taskflow.repository;

import com.mamadou.taskflow.entity.Task;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.UUID;

public interface TaskRepository extends JpaRepository<Task, UUID> {
}