package com.mini.repositry;

import org.springframework.data.jpa.repository.JpaRepository;

import com.mini.entity.Doctor;

public interface IDocRepo extends JpaRepository<Doctor, Integer> {

}
