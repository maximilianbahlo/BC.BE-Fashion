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

            trigger OnValidate()
            var
                BETFNFashionSetup: Record "BET FN Fashion Setup";
                NoSeries: Codeunit "No. Series";
            begin
                BETFNFashionSetup.Get();
                if "No." <> xRec."No." then begin
                    NoSeries.TestManual(BETFNFashionSetup."Package Scan Nos.");
                    "No. Series" := '';
                end;
            end;
        }
        field(2; "Document Type"; Enum "BET FN Package Scan Type")
        {
            Caption = 'Document Type';
        }
        field(3; "Created Date"; Date)
        {
            Caption = 'Created Date';
            Editable = false;
            ObsoleteState = Pending;
            ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
            ObsoleteTag = '23.1';
        }
        field(4; "Created Time"; Time)
        {
            Caption = 'Created Time';
            Editable = false;
            ObsoleteState = Pending;
            ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
            ObsoleteTag = '23.1';
        }
        field(5; "Created by user"; Code[50])
        {
            Caption = 'Created by user';
            Editable = false;
            ObsoleteState = Pending;
            ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
            ObsoleteTag = '23.1';
        }
        field(6; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(15; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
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
        NoSeries: Codeunit "No. Series";
    begin
        BETFNFashionSetup.Get();
        if "No." = '' then begin
            BETFNFashionSetup.TestField("Package Scan Nos.");
            if NoSeries.AreRelated(BETFNFashionSetup."Package Scan Nos.", xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := BETFNFashionSetup."Package Scan Nos.";
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;
    end;
}
