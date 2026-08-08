import os
import zipfile

def package_project():
    zip_name = "Sales_Business_Data_Analysis_Dashboard.zip"
    print(f"Creating ZIP archive: {zip_name}...")

    files_to_zip = [
        "README.txt",
        "HOW_TO_RUN.txt",
        "Explain.txt",
        "EXPLAIN.md",
        "generate_excel.py",
        os.path.join("sql", "01_schema_setup.sql"),
        os.path.join("sql", "02_data_insertion.sql"),
        os.path.join("sql", "03_business_analytics_queries.sql"),
        os.path.join("sql", "04_views_and_procedures.sql"),
        os.path.join("excel", "Sales_Data_Analysis_Dashboard.xlsx"),
        os.path.join("power_bi", "dax_measures.dax"),
        os.path.join("power_bi", "star_schema_documentation.md"),
        os.path.join("power_bi", "power_bi_report_guide.md"),
        os.path.join("web_dashboard", "index.html"),
        os.path.join("web_dashboard", "styles.css"),
        os.path.join("web_dashboard", "app.js"),
        os.path.join("screenshots", "web_dashboard_preview.jpg"),
        os.path.join("screenshots", "excel_dashboard_preview.jpg"),
    ]

    with zipfile.ZipFile(zip_name, 'w', zipfile.ZIP_DEFLATED) as zipf:
        for file in files_to_zip:
            if os.path.exists(file):
                zipf.write(file, arcname=file)
                print(f"  + Added: {file}")
            else:
                print(f"  ! Warning: {file} not found!")

    print(f"\nZIP file successfully created at: {os.path.abspath(zip_name)}")

if __name__ == "__main__":
    package_project()
