package com.capstone.service.impl;

import com.capstone.dao.ProductDao;
import com.capstone.dao.SupplierDao;
import com.capstone.dto.ReportDTO;
import com.capstone.service.ReportService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import javax.servlet.http.HttpServletResponse;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

@Service
public class ReportServiceImpl implements ReportService {

    @Autowired
    private ProductDao productDao;

    @Autowired
    private SupplierDao supplierDao;

    @Override
    public List<String> getAvailableReportTypes() {
        List<String> reportTypes = new ArrayList<>();
        reportTypes.add("Low Stock Report");
        reportTypes.add("Supplier Performance Report");
        reportTypes.add("Inventory Value Report");
        reportTypes.add("Custom Date Range Report");
        return reportTypes;
    }

    @Override
    public List<ReportDTO> generateReport(String reportType, String fromDate, String toDate) {
        List<Map<String, Object>> rawData;
        List<ReportDTO> report = new ArrayList<>();

        switch (reportType) {
            case "Low Stock Report":
                rawData = productDao.getLowStockProducts();
                for (Map<String, Object> row : rawData) {
                    report.add(new ReportDTO(
                            List.of("Product ID", "Name", "SKU", "Quantity"),
                            List.of(
                                    row.get("id").toString(),
                                    (String) row.get("name"),
                                    (String) row.get("sku"),
                                    row.get("quantity").toString()
                            )
                    ));
                }
                break;

            case "Supplier Performance Report":
                rawData = supplierDao.getSupplierPerformanceReport();
                for (Map<String, Object> row : rawData) {
                    report.add(new ReportDTO(
                            List.of("Supplier ID", "Supplier Name", "Product Count", "Avg Inventory Value"),
                            List.of(
                                    row.get("supplierId").toString(),
                                    (String) row.get("supplierName"),
                                    row.get("productCount").toString(),
                                    row.get("avgInventoryValue") != null ? row.get("avgInventoryValue").toString() : "0"
                            )
                    ));
                }
                break;

            case "Inventory Value Report":
                rawData = productDao.getInventoryValueReport();
                for (Map<String, Object> row : rawData) {
                    report.add(new ReportDTO(
                            List.of("Product ID", "Name", "Quantity", "Unit Price", "Total Value"),
                            List.of(
                                    row.get("id").toString(),
                                    (String) row.get("name"),
                                    row.get("quantity").toString(),
                                    row.get("unitPrice").toString(),
                                    row.get("totalValue").toString()
                            )
                    ));
                }
                break;

            case "Custom Date Range Report":
                rawData = productDao.getProductsByDateRange(fromDate, toDate);
                for (Map<String, Object> row : rawData) {
                    report.add(new ReportDTO(
                            List.of("Product ID", "Name", "SKU", "Quantity", "Unit Price"),
                            List.of(
                                    row.get("id").toString(),
                                    (String) row.get("name"),
                                    (String) row.get("sku"),
                                    row.get("quantity").toString(),
                                    row.get("unitPrice").toString()
                            )
                    ));
                }
                break;

            default:
                // return empty report
                break;
        }

        return report;
    }

    @Override
    public void downloadReportAsCSV(String reportType, HttpServletResponse response) {
        try {
            response.setContentType("text/csv");
            response.setHeader("Content-Disposition", "attachment; filename=\"" + reportType + ".csv\"");
            PrintWriter writer = response.getWriter();
            List<ReportDTO> data = generateReport(reportType, null, null);

            if (!data.isEmpty()) {
                writer.println(String.join(",", data.get(0).getHeaders()));
            }

            for (ReportDTO row : data) {
                writer.println(String.join(",", row.getValues()));
            }

            writer.flush();
            writer.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
