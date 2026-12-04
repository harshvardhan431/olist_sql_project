import argparse
from pathlib import Path
from dataclasses import dataclass,field
import logging
import csv

logger=logging.getLogger(__name__)


@dataclass
class AuditReport:
    file_name:str
    no_of_rows:int
    columns: list[str]=field(default_factory=list)#default factory creates a  new empty list for each instance of item
    missing_values: dict[str,int]=field(default_factory=dict)
    extra_values: int = 0


def audit_csv_file(file_path: Path)-> AuditReport:
    with file_path.open("r",encoding="utf-8-sig",newline="") as f:
        reader=csv.DictReader(f)
        columns=list(reader.fieldnames or [])
        missing_values={col:0 for col in columns}
        total_rows= 0
        extra_values= 0

        for row in reader:
            total_rows+=1

            extra_value=row.get(None)
            if extra_value:
                extra_values+=1
            for col in columns:
                value=row.get(col)
                if value is None or value.strip()=="":
                    missing_values[col]+=1

        return AuditReport(
            file_name=file_path.name,
            no_of_rows=total_rows,
            missing_values=missing_values,
            columns=columns,
            extra_values=extra_values
        )

        
def audit_directory(data_dir:Path)->list[AuditReport]:
    logger.info("the audit directory is hit")
    if not data_dir.exists() or not data_dir.is_dir():
        raise FileNotFoundError("there is no such directory")
    csv_files=sorted(data_dir.glob("*.csv"))
    if csv_files is None:
        logger.warning("no files exist in directory",data_dir)
        return[]
    return [audit_csv_file(file_path) for file_path in csv_files ]

def print_report(report:audit_csv_file)-> None:
    print(f"file {report.file_name}")
    print(f"no_of_rows {report.no_of_rows}")
    print(f"columns {report.columns}")
    print(f"missing_values {report.missing_values}")
    print(f"extra values {report.extra_values}")

    if report.extra_values > 0:
        logger.info("there are more values than compare to header")

    if report.missing_values:
        logger.info("there are nan or missing values in dataset")
        for col,count in report.missing_values.items():
            print(f" -{col} :{count}")

    return None


def parse_args() -> argparse.Namespace:
    default_dir = Path(__file__).resolve().parent.parent / "data" / "raw"
    parser = argparse.ArgumentParser(description="Audit CSV files for row counts and missing values.")
    parser.add_argument(
        "--data-dir",
        type=Path,
        default=default_dir,
        help=f"Directory containing raw CSV files (default: {default_dir})",
    )
    return parser.parse_args()


def main() -> int:
    logging.basicConfig(level=logging.INFO, format="%(levelname)s: %(message)s")
    args = parse_args()

    try:
        reports = audit_directory(args.data_dir)
    except FileNotFoundError as exc:
        logger.error("%s", exc)
        return 1

    if not reports:
        return 1

    for report in reports:
        print_report(report)

    return 0


if __name__ == "__main__":
    raise SystemExit(main())