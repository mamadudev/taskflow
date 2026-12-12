package com.mamadou.taskflow.repository;

import com.mamadou.taskflow.entity.Task;
import org.springframework.data.repository.CrudRepository;

import java.util.UUID;

public interface TaskRepository extends CrudRepository<Task, UUID> {
}
