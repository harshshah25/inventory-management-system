package com.capstone.service;


import com.capstone.dto.ReportDTO;

import javax.servlet.http.HttpServletResponse;
import java.util.List;

public interface ReportService {
    List<String> getAvailableReportTypes();
    List<ReportDTO> generateReport(String reportType, String fromDate, String toDate);
    void downloadReportAsCSV(String reportType, HttpServletResponse response);
}
