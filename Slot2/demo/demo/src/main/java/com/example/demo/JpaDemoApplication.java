package com.example.demo;

import com.example.demo.service.StudentService;
import org.springframework.boot.CommandLineRunner;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.Bean;

@SpringBootApplication
public class JpaDemoApplication {

	public static void main(String[] args) {
		SpringApplication.run(JpaDemoApplication.class, args);
	}

	@Bean
	public CommandLineRunner demo(StudentService service) {
		return args -> {
			// 1. Tạo mới sinh viên
			service.createStudent("Nguyễn Văn A", "a@fpt.edu.vn", 20);
			service.createStudent("Trần Thị B", "b@fpt.edu.vn", 21);

			// 2. In danh sách ban đầu
			System.out.println("--- Danh sách ban đầu ---");
			service.printAll();

			// 3. Thực hiện xóa sinh viên có ID = 1
			// Lưu ý: ID 1L là Long, chữ 'L' để chỉ định kiểu dữ liệu
			System.out.println("\n--- Đang thực hiện xóa sinh viên ID = 1 ---");
			service.deleteStudent(1L);

			// 4. In lại danh sách sau khi xóa để kiểm chứng
			System.out.println("\n--- Danh sách sau khi xóa ---");
			service.printAll();
		};
	}
}