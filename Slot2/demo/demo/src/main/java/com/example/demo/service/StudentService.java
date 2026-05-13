package com.example.demo.service;

import com.example.demo.entity.Student;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;


@Service


public class StudentService {
    @PersistenceContext
    private EntityManager em;

    @Transactional
    public void createStudent(String name, String email, int age) {
        Student s = new Student(name, email, age);
        em.persist(s);    // INSERT
        System.out.println("Saved with ID = " + s.getId());
    }

    @Transactional
    public void deleteStudent(Long id) {
        Student s = em.find(Student.class, id); // Tìm sinh viên trước khi xóa
        if (s != null) {
            em.remove(s); // Thực hiện DELETE
            System.out.println("Deleted Student ID: " + id);
        } else {
            System.out.println("Student ID " + id + " not found!");
        }
    }

    @Transactional(readOnly = true)
    public void printAll() {
        System.out.println("--- Current Student List ---");
        em.createQuery("SELECT s FROM Student s", Student.class)
                .getResultList()
                .forEach(System.out::println);
    }

}
