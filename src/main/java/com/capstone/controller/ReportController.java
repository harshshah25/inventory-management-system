package com.capstone.controller;


import com.capstone.dto.ReportDTO;
import com.capstone.service.ReportService;

import io.jsonwebtoken.io.IOException;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

import javax.servlet.http.HttpServletResponse;

@Controller
@RequestMapping("/admin")
public class ReportController {

    @Autowired
    private ReportService reportService;

    // Display Reports Page
    @GetMapping("/reports")
    public String showReportsPage(Model model) {
        model.addAttribute("reportTypes", reportService.getAvailableReportTypes());
        return "admin/reports";
    }

    // Generate Report
    @PostMapping("/reports/generate")
    public String generateReport(@RequestParam("reportType") String reportType,
                                 @RequestParam(value = "fromDate", required = false) String fromDate,
                                 @RequestParam(value = "toDate", required = false) String toDate,
                                 Model model) {

        List<ReportDTO> reportData = reportService.generateReport(reportType, fromDate, toDate);
        model.addAttribute("reportData", reportData);
        model.addAttribute("selectedReport", reportType);
        return "admin/reports";
    }

    // Optional: Download as CSV
    @GetMapping("/reports/download")
    public void downloadReport(@RequestParam("reportType") String reportType,
                               HttpServletResponse response) throws IOException {
        reportService.downloadReportAsCSV(reportType, response);
    }
}
