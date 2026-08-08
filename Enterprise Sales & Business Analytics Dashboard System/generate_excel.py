import os
import openpyxl
from openpyxl.styles import Font, PatternFill, Alignment, Border, Side
from openpyxl.utils import get_column_letter

def build_excel_dashboard():
    # Ensure excel folder exists
    os.makedirs('excel', exist_ok=True)
    file_path = os.path.join('excel', 'Sales_Data_Analysis_Dashboard.xlsx')

    wb = openpyxl.Workbook()
    wb.remove(wb.active) # Remove default sheet

    # Styling Palette (Corporate Dark Navy & Emerald Gold)
    NAVY_FILL = PatternFill(start_color="1E293B", end_color="1E293B", fill_type="solid")
    HEADER_FILL = PatternFill(start_color="0F172A", end_color="0F172A", fill_type="solid")
    KPI_CARD_FILL = PatternFill(start_color="E0F2FE", end_color="E0F2FE", fill_type="solid")

    FONT_TITLE = Font(name="Segoe UI", size=16, bold=True, color="FFFFFF")
    FONT_SUBTITLE = Font(name="Segoe UI", size=10, italic=True, color="94A3B8")
    FONT_HEADER = Font(name="Segoe UI", size=10, bold=True, color="FFFFFF")
    FONT_CARD_TITLE = Font(name="Segoe UI", size=9, bold=True, color="475569")
    FONT_CARD_VALUE = Font(name="Segoe UI", size=18, bold=True, color="0F172A")
    FONT_BODY = Font(name="Segoe UI", size=10, color="1E293B")
    FONT_BOLD = Font(name="Segoe UI", size=10, bold=True, color="0F172A")

    THIN_BORDER_SIDE = Side(border_style="thin", color="CBD5E1")
    BORDER_ALL = Border(left=THIN_BORDER_SIDE, right=THIN_BORDER_SIDE, top=THIN_BORDER_SIDE, bottom=THIN_BORDER_SIDE)

    # -------------------------------------------------------------------------
    # TAB 1: EXECUTIVE KPI DASHBOARD
    # -------------------------------------------------------------------------
    ws_dash = wb.create_sheet(title="Executive_KPI_Dashboard")
    ws_dash.views.sheetView[0].showGridLines = True

    # Title Banner
    ws_dash["A1"] = "  ENTERPRISE SALES & BUSINESS ANALYTICS DASHBOARD"
    ws_dash["A1"].font = FONT_TITLE
    ws_dash["A1"].fill = NAVY_FILL
    ws_dash.merge_cells("A1:H2")
    ws_dash["A1"].alignment = Alignment(vertical="center")

    # Subtitle
    ws_dash["A3"] = "  Executive Summary & Multi-Year Financial Performance | Data Refreshed: Q3 2025"
    ws_dash["A3"].font = FONT_SUBTITLE
    ws_dash["A3"].fill = PatternFill(start_color="334155", end_color="334155", fill_type="solid")
    ws_dash.merge_cells("A3:H3")
    ws_dash["A3"].alignment = Alignment(vertical="center")

    # KPI Metric Cards Setup
    kpis = [
        ("TOTAL NET REVENUE", "=SUM(Raw_Sales_Data!N2:N35)", "$#,##0.00", 5, 1, 5, 2, 6, 1, 7, 2),
        ("TOTAL NET PROFIT", "=SUM(Raw_Sales_Data!P2:P35)", "$#,##0.00", 5, 3, 5, 4, 6, 3, 7, 4),
        ("OVERALL PROFIT MARGIN", "=C6/A6", "0.0%", 5, 5, 5, 6, 6, 5, 7, 6),
        ("AVERAGE ORDER VALUE (AOV)", "=AVERAGE(Raw_Sales_Data!N2:N35)", "$#,##0.00", 5, 7, 5, 8, 6, 7, 7, 8),
    ]

    for title, formula, num_format, tr1, tc1, tr2, tc2, vr1, vc1, vr2, vc2 in kpis:
        # Title merge
        ws_dash.cell(row=tr1, column=tc1, value=title).font = FONT_CARD_TITLE
        ws_dash.cell(row=tr1, column=tc1).fill = KPI_CARD_FILL
        ws_dash.cell(row=tr1, column=tc1).alignment = Alignment(horizontal="center", vertical="center")
        ws_dash.merge_cells(start_row=tr1, start_column=tc1, end_row=tr2, end_column=tc2)

        # Value merge
        ws_dash.cell(row=vr1, column=vc1, value=formula).font = FONT_CARD_VALUE
        ws_dash.cell(row=vr1, column=vc1).fill = KPI_CARD_FILL
        ws_dash.cell(row=vr1, column=vc1).number_format = num_format
        ws_dash.cell(row=vr1, column=vc1).alignment = Alignment(horizontal="center", vertical="center")
        ws_dash.merge_cells(start_row=vr1, start_column=vc1, end_row=vr2, end_column=vc2)

    # Regional Revenue Breakdown Table in Dashboard
    ws_dash["A10"] = "REGIONAL PERFORMANCE SUMMARY"
    ws_dash["A10"].font = Font(name="Segoe UI", size=11, bold=True, color="0F172A")

    headers_reg = ["Region Name", "Total Orders", "Net Revenue ($)", "Net Profit ($)", "Profit Margin %"]
    for col_idx, h in enumerate(headers_reg, start=1):
        cell = ws_dash.cell(row=11, column=col_idx)
        cell.value = h
        cell.font = FONT_HEADER
        cell.fill = HEADER_FILL
        cell.alignment = Alignment(horizontal="center")

    regions_list = [
        "North America - East",
        "North America - West",
        "North America - Central",
        "North America - South",
        "International - Europe"
    ]

    for idx, reg in enumerate(regions_list, start=12):
        ws_dash.cell(row=idx, column=1, value=reg).font = FONT_BODY
        ws_dash.cell(row=idx, column=2, value=f'=COUNTIF(Raw_Sales_Data!H2:H35, "{reg}")').number_format = "#,##0"
        ws_dash.cell(row=idx, column=3, value=f'=SUMIF(Raw_Sales_Data!H2:H35, "{reg}", Raw_Sales_Data!N2:N35)').number_format = "$#,##0.00"
        ws_dash.cell(row=idx, column=4, value=f'=SUMIF(Raw_Sales_Data!H2:H35, "{reg}", Raw_Sales_Data!P2:P35)').number_format = "$#,##0.00"
        ws_dash.cell(row=idx, column=5, value=f'=D{idx}/C{idx}').number_format = "0.0%"

        for c in range(1, 6):
            ws_dash.cell(row=idx, column=c).border = BORDER_ALL

    # Total Row for Regional Table
    ws_dash.cell(row=17, column=1, value="Total / Average").font = FONT_BOLD
    ws_dash.cell(row=17, column=2, value="=SUM(B12:B16)").number_format = "#,##0"
    ws_dash.cell(row=17, column=3, value="=SUM(C12:C16)").number_format = "$#,##0.00"
    ws_dash.cell(row=17, column=4, value="=SUM(D12:D16)").number_format = "$#,##0.00"
    ws_dash.cell(row=17, column=5, value="=D17/C17").number_format = "0.0%"
    for c in range(1, 6):
        ws_dash.cell(row=17, column=c).font = FONT_BOLD
        ws_dash.cell(row=17, column=c).fill = PatternFill(start_color="F1F5F9", end_color="F1F5F9", fill_type="solid")
        ws_dash.cell(row=17, column=c).border = BORDER_ALL

    # Product Category Breakdown Table
    ws_dash["A20"] = "PRODUCT CATEGORY CONTRIBUTION"
    ws_dash["A20"].font = Font(name="Segoe UI", size=11, bold=True, color="0F172A")

    headers_cat = ["Category", "Units Sold", "Net Revenue ($)", "Net Profit ($)", "Margin %"]
    for col_idx, h in enumerate(headers_cat, start=1):
        cell = ws_dash.cell(row=21, column=col_idx)
        cell.value = h
        cell.font = FONT_HEADER
        cell.fill = HEADER_FILL
        cell.alignment = Alignment(horizontal="center")

    categories = ["Technology", "Furniture", "Software & Services"]
    for idx, cat in enumerate(categories, start=22):
        ws_dash.cell(row=idx, column=1, value=cat).font = FONT_BODY
        ws_dash.cell(row=idx, column=2, value=f'=SUMIF(Raw_Sales_Data!E2:E35, "{cat}", Raw_Sales_Data!J2:J35)').number_format = "#,##0"
        ws_dash.cell(row=idx, column=3, value=f'=SUMIF(Raw_Sales_Data!E2:E35, "{cat}", Raw_Sales_Data!N2:N35)').number_format = "$#,##0.00"
        ws_dash.cell(row=idx, column=4, value=f'=SUMIF(Raw_Sales_Data!E2:E35, "{cat}", Raw_Sales_Data!P2:P35)').number_format = "$#,##0.00"
        ws_dash.cell(row=idx, column=5, value=f'=D{idx}/C{idx}').number_format = "0.0%"
        for c in range(1, 6):
            ws_dash.cell(row=idx, column=c).border = BORDER_ALL

    # -------------------------------------------------------------------------
    # TAB 2: RAW SALES DATA
    # -------------------------------------------------------------------------
    ws_data = wb.create_sheet(title="Raw_Sales_Data")
    ws_data.views.sheetView[0].showGridLines = True

    raw_headers = [
        "Order Number", "Order Date", "Customer Name", "Customer Segment", "Product Category",
        "Product Name", "Sales Rep", "Region", "Sales Channel", "Quantity",
        "Unit Price ($)", "Discount %", "Gross Revenue ($)", "Net Revenue ($)", "Unit Cost ($)",
        "Net Profit ($)", "Status"
    ]

    for col_idx, h in enumerate(raw_headers, start=1):
        cell = ws_data.cell(row=1, column=col_idx)
        cell.value = h
        cell.font = FONT_HEADER
        cell.fill = NAVY_FILL
        cell.alignment = Alignment(horizontal="center", vertical="center")

    transactions = [
        ("ORD-2024-1001", "2024-01-10", "Acme Corporation", "Enterprise", "Technology", "UltraBook Pro 15", "Sarah Jenkins", "North America - East", "Direct B2B", 10, 1499.99, 0.05, 850.00, "Completed"),
        ("ORD-2024-1002", "2024-01-14", "Nexus Tech Solutions", "Enterprise", "Software & Services", "Enterprise ERP Suite", "Michael Chang", "North America - West", "Field Sales", 5, 3999.00, 0.10, 1200.00, "Completed"),
        ("ORD-2024-1003", "2024-01-18", "Midwest Financial", "SMB", "Furniture", "ErgoComfort Chair", "David Rossi", "North America - Central", "Online Store", 15, 429.99, 0.00, 180.00, "Completed"),
        ("ORD-2024-1004", "2024-01-22", "Vanguard Health", "Enterprise", "Software & Services", "CyberShield Security", "Emily Watson", "North America - South", "Direct B2B", 20, 899.00, 0.12, 300.00, "Completed"),
        ("ORD-2024-1005", "2024-01-28", "EuroStar Holdings", "Enterprise", "Software & Services", "BI Data Analytics Pro", "James Wilson", "International - Europe", "Field Sales", 12, 599.00, 0.05, 150.00, "Completed"),
        ("ORD-2024-1006", "2024-02-05", "Apex Global Logistics", "SMB", "Technology", "CloudSync Earbuds", "Priya Sharma", "North America - East", "Online Store", 50, 119.99, 0.08, 35.00, "Completed"),
        ("ORD-2024-1007", "2024-02-12", "State Dept of Ed", "Government", "Furniture", "Smart Standing Desk", "Alex Martinez", "North America - West", "Direct B2B", 8, 699.99, 0.00, 290.00, "Completed"),
        ("ORD-2024-1008", "2024-02-18", "Horizon Retail Group", "Consumer", "Technology", "4K Curved Monitor 32\"", "Emily Watson", "North America - South", "Retail Partner", 15, 499.99, 0.05, 240.00, "Completed"),
        ("ORD-2024-1009", "2024-02-25", "Acme Corporation", "Enterprise", "Software & Services", "Enterprise ERP Suite", "Sarah Jenkins", "North America - East", "Direct B2B", 10, 3999.00, 0.15, 1200.00, "Completed"),
        ("ORD-2024-1010", "2024-03-02", "Nexus Tech Solutions", "Enterprise", "Technology", "UltraBook Pro 15", "Michael Chang", "North America - West", "Field Sales", 25, 1499.99, 0.075, 850.00, "Completed"),
        ("ORD-2024-1011", "2024-03-10", "Midwest Financial", "SMB", "Software & Services", "BI Data Analytics Pro", "Jessica Taylor", "North America - Central", "Online Store", 30, 599.00, 0.10, 150.00, "Completed"),
        ("ORD-2024-1012", "2024-03-19", "Vanguard Health", "Enterprise", "Furniture", "Smart Standing Desk", "Emily Watson", "North America - South", "Direct B2B", 12, 699.99, 0.05, 290.00, "Completed"),
        ("ORD-2024-1013", "2024-04-04", "EuroStar Holdings", "Enterprise", "Software & Services", "CyberShield Security", "James Wilson", "International - Europe", "Field Sales", 15, 899.00, 0.00, 300.00, "Completed"),
        ("ORD-2024-1014", "2024-04-15", "Apex Global Logistics", "SMB", "Technology", "USB-C Multi-Dock", "Priya Sharma", "North America - East", "Online Store", 100, 89.99, 0.10, 25.00, "Completed"),
        ("ORD-2024-1015", "2024-04-28", "State Dept of Ed", "Government", "Technology", "4K Curved Monitor 32\"", "Alex Martinez", "North America - West", "Retail Partner", 20, 499.99, 0.04, 240.00, "Completed"),
        ("ORD-2025-2001", "2025-01-08", "Acme Corporation", "Enterprise", "Software & Services", "Enterprise ERP Suite", "Sarah Jenkins", "North America - East", "Direct B2B", 20, 3999.00, 0.10, 1200.00, "Completed"),
        ("ORD-2025-2002", "2025-01-15", "Nexus Tech Solutions", "Enterprise", "Technology", "UltraBook Pro 15", "Michael Chang", "North America - West", "Field Sales", 30, 1499.99, 0.06, 850.00, "Completed"),
        ("ORD-2025-2003", "2025-01-24", "Vanguard Health", "Enterprise", "Software & Services", "CyberShield Security", "Emily Watson", "North America - South", "Direct B2B", 25, 899.00, 0.05, 300.00, "Completed"),
        ("ORD-2025-2004", "2025-02-02", "EuroStar Holdings", "Enterprise", "Software & Services", "BI Data Analytics Pro", "James Wilson", "International - Europe", "Field Sales", 18, 599.00, 0.00, 150.00, "Completed"),
        ("ORD-2025-2005", "2025-02-14", "Apex Global Logistics", "SMB", "Technology", "4K Curved Monitor 32\"", "Priya Sharma", "North America - East", "Online Store", 35, 499.99, 0.08, 240.00, "Completed"),
        ("ORD-2025-2006", "2025-02-26", "State Dept of Ed", "Government", "Furniture", "Smart Standing Desk", "Alex Martinez", "North America - West", "Direct B2B", 15, 699.99, 0.05, 290.00, "Completed"),
        ("ORD-2025-2007", "2025-03-10", "Midwest Financial", "SMB", "Furniture", "ErgoComfort Chair", "David Rossi", "North America - Central", "Retail Partner", 22, 429.99, 0.00, 180.00, "Completed"),
        ("ORD-2025-2008", "2025-03-22", "Horizon Retail Group", "Consumer", "Technology", "CloudSync Earbuds", "Emily Watson", "North America - South", "Online Store", 90, 119.99, 0.10, 35.00, "Completed"),
        ("ORD-2025-2009", "2025-04-05", "Acme Corporation", "Enterprise", "Technology", "UltraBook Pro 15", "Sarah Jenkins", "North America - East", "Direct B2B", 15, 1499.99, 0.05, 850.00, "Completed"),
        ("ORD-2025-2010", "2025-04-18", "Nexus Tech Solutions", "Enterprise", "Software & Services", "Enterprise ERP Suite", "Michael Chang", "North America - West", "Field Sales", 10, 3999.00, 0.12, 1200.00, "Completed"),
        ("ORD-2025-2011", "2025-05-02", "Vanguard Health", "Enterprise", "Software & Services", "BI Data Analytics Pro", "Emily Watson", "North America - South", "Direct B2B", 40, 599.00, 0.075, 150.00, "Completed"),
        ("ORD-2025-2012", "2025-05-19", "EuroStar Holdings", "Enterprise", "Software & Services", "CyberShield Security", "James Wilson", "International - Europe", "Field Sales", 20, 899.00, 0.05, 300.00, "Completed"),
        ("ORD-2025-2013", "2025-06-08", "Apex Global Logistics", "SMB", "Technology", "USB-C Multi-Dock", "Priya Sharma", "North America - East", "Online Store", 150, 89.99, 0.15, 25.00, "Completed"),
        ("ORD-2025-2014", "2025-06-25", "State Dept of Ed", "Government", "Furniture", "Smart Standing Desk", "Alex Martinez", "North America - West", "Direct B2B", 20, 699.99, 0.10, 290.00, "Completed"),
        ("ORD-2025-2015", "2025-07-11", "Midwest Financial", "SMB", "Technology", "4K Curved Monitor 32\"", "Jessica Taylor", "North America - Central", "Retail Partner", 28, 499.99, 0.00, 240.00, "Completed"),
    ]

    for row_idx, data in enumerate(transactions, start=2):
        (ord_num, ord_date, cust_name, cust_seg, prod_cat, prod_name, rep_name, region, channel, qty, price, disc, cost, status) = data

        ws_data.cell(row=row_idx, column=1, value=ord_num)
        ws_data.cell(row=row_idx, column=2, value=ord_date)
        ws_data.cell(row=row_idx, column=3, value=cust_name)
        ws_data.cell(row=row_idx, column=4, value=cust_seg)
        ws_data.cell(row=row_idx, column=5, value=prod_cat)
        ws_data.cell(row=row_idx, column=6, value=prod_name)
        ws_data.cell(row=row_idx, column=7, value=rep_name)
        ws_data.cell(row=row_idx, column=8, value=region)
        ws_data.cell(row=row_idx, column=9, value=channel)
        ws_data.cell(row=row_idx, column=10, value=qty).number_format = "#,##0"
        ws_data.cell(row=row_idx, column=11, value=price).number_format = "$#,##0.00"
        ws_data.cell(row=row_idx, column=12, value=disc).number_format = "0.0%"

        # Excel Formulas
        ws_data.cell(row=row_idx, column=13, value=f"=J{row_idx}*K{row_idx}").number_format = "$#,##0.00"
        ws_data.cell(row=row_idx, column=14, value=f"=M{row_idx}*(1-L{row_idx})").number_format = "$#,##0.00"
        ws_data.cell(row=row_idx, column=15, value=cost).number_format = "$#,##0.00"
        ws_data.cell(row=row_idx, column=16, value=f"=N{row_idx}-(J{row_idx}*O{row_idx})").number_format = "$#,##0.00"
        ws_data.cell(row=row_idx, column=17, value=status)

        for c in range(1, 18):
            ws_data.cell(row=row_idx, column=c).font = FONT_BODY
            ws_data.cell(row=row_idx, column=c).border = BORDER_ALL

    # -------------------------------------------------------------------------
    # TAB 3: SALES REP TARGET ATTAINMENT
    # -------------------------------------------------------------------------
    ws_rep = wb.create_sheet(title="Sales_Rep_Performance")
    ws_rep.views.sheetView[0].showGridLines = True

    ws_rep["A1"] = "  SALES REPRESENTATIVE QUOTA & TARGET ACHIEVEMENT"
    ws_rep["A1"].font = FONT_TITLE
    ws_rep["A1"].fill = NAVY_FILL
    ws_rep.merge_cells("A1:G1")

    rep_headers = ["Sales Rep", "Region", "Quarterly Target ($)", "Actual Sales ($)", "Variance ($)", "Achievement %", "Status"]
    for col_idx, h in enumerate(rep_headers, start=1):
        cell = ws_rep.cell(row=3, column=col_idx)
        cell.value = h
        cell.font = FONT_HEADER
        cell.fill = HEADER_FILL
        cell.alignment = Alignment(horizontal="center")

    rep_data = [
        ("Sarah Jenkins", "North America - East", 170000.00),
        ("Michael Chang", "North America - West", 200000.00),
        ("David Rossi", "North America - Central", 150000.00),
        ("Emily Watson", "North America - South", 180000.00),
        ("James Wilson", "International - Europe", 140000.00),
        ("Priya Sharma", "North America - East", 110000.00),
        ("Alex Martinez", "North America - West", 130000.00),
        ("Jessica Taylor", "North America - Central", 105000.00)
    ]

    for idx, (rep, reg, target) in enumerate(rep_data, start=4):
        ws_rep.cell(row=idx, column=1, value=rep).font = FONT_BODY
        ws_rep.cell(row=idx, column=2, value=reg).font = FONT_BODY
        ws_rep.cell(row=idx, column=3, value=target).number_format = "$#,##0.00"
        ws_rep.cell(row=idx, column=4, value=f'=SUMIF(Raw_Sales_Data!G2:G35, "{rep}", Raw_Sales_Data!N2:N35)').number_format = "$#,##0.00"
        ws_rep.cell(row=idx, column=5, value=f'=D{idx}-C{idx}').number_format = "$#,##0.00"
        ws_rep.cell(row=idx, column=6, value=f'=D{idx}/C{idx}').number_format = "0.0%"

        status_cell = ws_rep.cell(row=idx, column=7, value=f'=IF(F{idx}>=1, "Target Met", "Below Target")')
        status_cell.alignment = Alignment(horizontal="center")
        status_cell.font = FONT_BOLD

        for c in range(1, 8):
            ws_rep.cell(row=idx, column=c).border = BORDER_ALL

    # Column Width adjustment
    for sheet in wb.worksheets:
        for col in sheet.columns:
            max_len = 0
            col_letter = get_column_letter(col[0].column)
            for cell in col:
                val_str = str(cell.value or '')
                if val_str.startswith('='):
                    val_str = "123,456.78"
                if len(val_str) > max_len:
                    max_len = len(val_str)
            sheet.column_dimensions[col_letter].width = max(max_len + 4, 14)

    wb.save(file_path)
    print(f"Excel workbook successfully generated at: {file_path}")

if __name__ == "__main__":
    build_excel_dashboard()
