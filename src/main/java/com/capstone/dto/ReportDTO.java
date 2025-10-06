package com.capstone.dto;


import java.util.List;

public class ReportDTO {
    private List<String> headers;
    private List<String> values;

    public ReportDTO() {}

    public ReportDTO(List<String> headers, List<String> values) {
        this.headers = headers;
        this.values = values;
    }

    public List<String> getHeaders() {
        return headers;
    }

    public void setHeaders(List<String> headers) {
        this.headers = headers;
    }

    public List<String> getValues() {
        return values;
    }

    public void setValues(List<String> values) {
        this.values = values;
    }
}
