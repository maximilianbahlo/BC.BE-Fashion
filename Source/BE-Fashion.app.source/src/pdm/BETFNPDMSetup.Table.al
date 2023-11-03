/// <summary>
/// [pdm]
/// Modules: 
/// </summary>
table 5138661 "BET FN PDM Setup"
{
    // BEDAV DAN 22.11.2016 div. Felder für Bild-Pfade entfernt, da durch [fashion-documents] abgelöst
    // beterna FD 25.07.17  - Feld 27 - Toleranzfaktor bei Maßtabellen
    // beterna USC 05.02.18 alle Nummernserie-Felder auf Code20 umgestellt (Upgrade NAV2018)

    Caption = 'PDM Setup';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Primary Key';
        }
        field(2; Calculations; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Calculation No. Serie';
            TableRelation = "No. Series";
        }
        field(3; "Sample Orders"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Sample Orders No. Series';
            TableRelation = "No. Series";
        }
        field(4; "Sample Location"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Sample Location';
            TableRelation = Location;
        }
        field(6; Collections; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Collections';
            TableRelation = "No. Series";
        }
        field(7; "Transfer Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer Location Prod. Order';
            TableRelation = Location;
        }
        field(9; "Photo Path"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Photo Path';

            trigger OnValidate()
            var
            // EDISetup_LT: Record "BET FN EDI Setup";
            begin
                // EDISetup_LT.CheckPath("Photo Path");
            end;
        }
        field(12; "Use Style Card"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Use Style Card';
        }
        field(16; "Default Item Procedure"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Default Item Procedure';
            TableRelation = "BET FN Model Procedure Tmplt";
        }
        field(17; "Production BOM Template"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Production BOM Template';
            NotBlank = true;
            TableRelation = "Production BOM Header" where("BET FN Is Template" = const(true));
        }
        field(22; Ingredients; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Ingredients';
            TableRelation = "No. Series";
        }
        field(23; "Washing Labels Font"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Washing Labels Font';

            trigger OnValidate()
            var
                WashingLabels_LT: Record "BET FN Washing Labels";
                YouCannotChangeErr: Label 'You can not change %1. There are already %2.', Comment = '%1, %2';
            begin
                if xRec."Washing Labels Font" <> '' then begin
                    WashingLabels_LT.Reset();
                    WashingLabels_LT.SetFilter("Picture Text", '<>%1', '');
                    if not WashingLabels_LT.IsEmpty() then
                        Error(YouCannotChangeErr, "Washing Labels Font", WashingLabels_LT.TableCaption());
                end;
            end;
        }
        field(24; "Show Details Page"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Show Details Page';
            Description = 'BEDAV USC 21.08.12';
            InitValue = "Model Card";
            OptionCaption = 'Item Card,Model Card';
            OptionMembers = "Item Card","Model Card";
        }
        field(25; "Admeasurement Scale Nos."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Admeasurement Scale Nos.';
            Description = 'beterna FD 21.06.17';
            TableRelation = "No. Series";
        }
        field(26; "Prod. Admeasurement Scale Nos."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Prod. Admeasurement Scale Nos.';
            Description = 'beterna FD 21.06.17';
            TableRelation = "No. Series";
        }
        field(27; "Admeas. Scale Tolerance Factor"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Admeas. Scale Tolerance Factor';
            Description = 'beterna FD 25.07.17';
            MinValue = 0;
        }
    }

    keys
    {
        key(Key1; "Primary Key")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

