/// <summary>
/// [pdm]
/// Modules: 
/// </summary>
table 5138661 "BET FN PDM Setup"
{

    Caption = 'PDM Setup';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Washing Labels" = r;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
        }
        field(2; Calculations; Code[20])
        {
            Caption = 'Calculation No. Serie';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the Calculation No. Series.';
        }
        field(3; "Sample Orders"; Code[20])
        {
            Caption = 'Sample Purhase Orders No. Series';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the Sample Purchase Order No. Series, used in Process Chain Process';
        }
        field(4; "Sample Location"; Code[10])
        {
            Caption = 'Sample Purchase Location';
            TableRelation = Location;
            ToolTip = 'Specifies the Sample Purchase Location, used in Process Chain Process.';
        }
        field(6; Collections; Code[20])
        {
            Caption = 'Collections';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the Collections.';
        }
        field(7; "Transfer Location Code"; Code[10])
        {
            Caption = 'Transfer Location Prod. Order';
            TableRelation = Location;
            ToolTip = 'Specifies the Transfer Location Code.';
        }
        field(9; "Photo Path"; Text[250])
        {
            Caption = 'Photo Path';
            ToolTip = 'Specifies the Photo Path.';
            trigger OnValidate()
            var
            // EDISetup_LT: Record "BET FN EDI Setup";
            begin
                // EDISetup_LT.CheckPath("Photo Path");
            end;
        }
        field(12; "Use Style Card"; Boolean)
        {
            Caption = 'Use Style Card';
            ToolTip = 'Specifies the Use Style Card.';
            ObsoleteState = Pending;
            ObsoleteReason = '#37157 Pending - Never used in the system';
            ObsoleteTag = '26.5';

        }
        field(16; "Default Item Procedure"; Code[10])
        {
            Caption = 'Default Item Procedure';
            TableRelation = "BET FN Model Procedure Tmplt";
            ToolTip = 'Specifies the Default Item Procedure.';
            ObsoleteState = Pending;
            ObsoleteReason = '#37157 Pending - Not used anymore';
            ObsoleteTag = '26.5';
        }
        field(17; "Production BOM Template"; Code[20])
        {
            Caption = 'Production BOM Template';
            NotBlank = true;
            TableRelation = "Production BOM Header" where("BET FN Is Template" = const(true));
            ToolTip = 'Specifies the Production BOM Template.';
        }
        field(22; Ingredients; Code[20])
        {
            Caption = 'Ingredients';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the Ingredients.';
        }
        field(23; "Washing Labels Font"; Text[100])
        {
            ObsoleteState = Pending;
            ObsoleteReason = 'Font is not used anymore to show the washing label symbols.';
            ObsoleteTag = '25.2';
            Caption = 'Washing Labels Font';
            ToolTip = 'Specifies the Washing Labels Font.';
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
            Caption = 'Show Details Page';
            InitValue = "Model Card";
            OptionCaption = 'Item Card,Model Card';
            OptionMembers = "Item Card","Model Card";
            ToolTip = 'Specifies the Show Details Page.';
        }
        field(25; "Admeasurement Scale Nos."; Code[20])
        {
            Caption = 'Admeasurement Scale Nos.';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the Admeasurement Scale number-series.';
        }
        field(26; "Prod. Admeasurement Scale Nos."; Code[20])
        {
            Caption = 'Prod. Admeasurement Scale Nos.';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the Prod. Admeasurement Scale number-series.';
        }
        field(27; "Admeas. Scale Tolerance Factor"; Decimal)
        {
            Caption = 'Admeas. Scale Tolerance Factor';
            MinValue = 0;
            ToolTip = 'Specifies the Admeas. Scale Tolerance Factor.';
        }
        field(30; "Sample Sales Orders"; Code[20])
        {
            Caption = 'Sample Sales Orders No. Series';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the Sample Sales Order No. Series, used in Process Chain Process.';
        }
        field(31; "Sample Sales Location"; Code[10])
        {
            Caption = 'Sample Sales Location';
            TableRelation = Location;
            ToolTip = 'Specifies the Sample Sales Location, used in Process Chain Process.';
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