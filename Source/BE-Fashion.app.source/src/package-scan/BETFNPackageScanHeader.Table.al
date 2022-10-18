/// <summary>
/// [package-scan]
/// Modules: 
/// </summary>
table 5079298 "BET FN Package Scan Header"
{
    Caption = 'Package Scan Header';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            DataClassification = CustomerContent;

            trigger OnValidate()
            var
                BETFNFashionSetup: Record "BET FN Fashion Setup";
                NoSeriesManagement: Codeunit NoSeriesManagement;
            begin
                BETFNFashionSetup.Get();
                if "No." <> xRec."No." then begin
                    NoSeriesManagement.TestManual(BETFNFashionSetup."Package Scan Nos.");
                    "No. Series" := '';
                end;
            end;
        }
        field(2; "Document Type"; Enum "BET FN Package Scan Type")
        {
            Caption = 'Document Type';
            DataClassification = CustomerContent;
        }
        field(3; "Created Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Created Date';
            Editable = false;
        }
        field(4; "Created Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Created Time';
            Editable = false;
        }
        field(5; "Created by user"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Created by user';
            Editable = false;
        }
        field(6; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(15; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            DataClassification = CustomerContent;
            TableRelation = "No. Series";
        }
    }
    keys
    {
        key(PK; "No.", "Document Type")
        {
            Clustered = true;
        }
    }

    trigger OnDelete()
    var
        BETFNPackageScanLine: Record "BET FN Package Scan Line";
    begin
        BETFNPackageScanLine.Reset();
        BETFNPackageScanLine.SetRange("Document No.", "No.");
        BETFNPackageScanLine.SetRange("Document Type", "Document Type");
        BETFNPackageScanLine.DeleteAll(false);
    end;

    trigger OnInsert()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        NoSeriesManagement: Codeunit NoSeriesManagement;
    begin
        BETFNFashionSetup.Get();
        if "No." = '' then begin
            BETFNFashionSetup.TestField("Package Scan Nos.");
            NoSeriesManagement.InitSeries(BETFNFashionSetup."Package Scan Nos.", '', WorkDate(), "No.", "No. Series");
        end;

        "Created Date" := WorkDate();
        "Created Time" := Time();
        "Created by user" := UserId();
    end;
}
