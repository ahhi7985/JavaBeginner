package com.example.demo;

import com.example.demo.entity.Student;
import com.example.demo.service.StudentService;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.transaction.annotation.Transactional;

import static org.junit.jupiter.api.Assertions.*;

@SpringBootTest
@Transactional // Đảm bảo dữ liệu test không bị lưu thật vào DB sau khi test xong
public class StudentTest {

    @Autowired
    private StudentService studentService;

    @PersistenceContext
    private EntityManager entityManager;

    @Test
    public void testCreateStudent() {
        // 1. CHỦ ĐỘNG TẠO MỚI sinh viên để test
        Student newStudent = new Student("Nguyễn Văn A", "a@fpt.edu.vn", 20);
        entityManager.persist(newStudent);
        entityManager.flush(); // Đẩy vào DB để lấy ID thực tế

        Long id = newStudent.getId(); // Lấy ID vừa tạo (có thể là 1, 2, 3...)

        // 2. Lấy sinh viên vừa tạo ra để kiểm tra cập nhật
        Student student = entityManager.find(Student.class, id);
        assertNotNull(student, "Sinh viên vừa tạo phải tồn tại");

        // 3. Thực hiện cập nhật thông tin
        student.setFullName("Nguyễn Văn A Updated");
        student.setEmail("a.updated@fpt.edu.vn");
        student.setAge(22);

        entityManager.merge(student);
        entityManager.flush();

        // 4. Kiểm tra lại thông tin
        assertEquals("Nguyễn Văn A Updated", student.getFullName());
        assertEquals("a.updated@fpt.edu.vn", student.getEmail());
        assertEquals(22, student.getAge());
    }

    @Test
    public void testDeleteStudent() {
        // 1. Tìm sinh viên ID = 2 (Được tạo từ CommandLineRunner)
        Student studentBeforeDelete = entityManager.find(Student.class, 2L);
        assertNotNull(studentBeforeDelete, "Sinh viên ID 2 phải tồn tại trước khi xóa");

        // 2. Gọi phương thức xóa từ StudentService
        studentService.deleteStudent(2L);

        // Đẩy lệnh xóa xuống DB và làm sạch cache để đảm bảo kết quả chính xác
        entityManager.flush();
        entityManager.clear();

        // 3. Thử tìm lại sinh viên đã xóa
        Student studentAfterDelete = entityManager.find(Student.class, 2L);

        // 4. Khẳng định kết quả phải là null (Đã xóa thành công)
        assertNull(studentAfterDelete, "Sinh viên phải không còn tồn tại trong database sau khi xóa");
    }
}