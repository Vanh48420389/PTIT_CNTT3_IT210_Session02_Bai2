package org.example.it210_session02.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.example.it210_session02.model.Student;
import java.util.Arrays;
import java.util.List;

@Controller
public class ReportController {

    @GetMapping("/report")
    public String showReport(Model model) {
        List<Student> students = Arrays.asList(
                new Student(1, "Đoàn Việt Anh", 9.5),
                new Student(2, "Nguyễn Văn A", 6.5),
                new Student(3, "Trần Thị B", 4.0)
        );

        model.addAttribute("studentList", students);

        return "Bai2/report";
    }
}