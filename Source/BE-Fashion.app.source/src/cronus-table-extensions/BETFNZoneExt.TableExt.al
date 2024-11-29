/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232670 "BET FN Zone Ext" extends Zone
{
    // Fashion WHS
    // FN WHS Multipicking 2 Step FL 07.04.16 Feld 5232695
    // 
    // BEDAV FL 14.04.16 BinIsMultiPicking
    // beterna KWE 26.08.2019 - "BinIsMultiPicking_FN" in COD5232573 ausgelagert

    fields
    {
        field(5232650; "BET FN Fixed"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Fixed';
            ToolTip = 'Specifies if the zone is fixed.';
        }
        field(5232651; "BET FN Picking Zone"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Picking Zone';
            ToolTip = 'Specifies if the zone is a picking zone.';
        }
        field(5232652; "BET FN Reserve Zone"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Reserve Zone';
            ToolTip = 'Specifies if the zone is a reserve zone.';
        }
        field(5232653; "BET FN Short Name"; Text[15])
        {
            DataClassification = CustomerContent;
            Caption = 'MDE Short Name';
            ToolTip = 'Specifies the Short Name.';
        }
        field(5232654; "BET FN Replenish"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Replenish';
            ToolTip = 'Specifies if the zone will be replenished.';
            trigger OnValidate()
            begin
                if "BET FN Replenish" then
                    Validate("BET FN Replenish From Location", "Location Code")
                else
                    Validate("BET FN Replenish From Location", '');
            end;
        }
        field(5232655; "BET FN Replenish From Location"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Replenish from Location';
            Editable = false;
            ToolTip = 'Specifies the location code where the zone is replenished from.';
            trigger OnValidate()
            begin
                if "BET FN Replenish From Location" <> '' then begin
                    TestField("BET FN Replenish");

                    // Aktuell, da die Nachsortierung nur für den gleichen Lagerort realisiert ist...
                    TestField("BET FN Replenish From Location", "Location Code");
                end else
                    Validate("BET FN Replenish From Zone", '');
            end;
        }
        field(5232656; "BET FN Replenish From Zone"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Nachsortierung aus Zone';
            TableRelation = Zone.Code where("Location Code" = field("BET FN Replenish From Location"));
            ToolTip = 'Specifies the zone code where the zone is replenished from.';
            trigger OnValidate()
            var
                ElementsAreTheSameErr: Label '%1 and %2 are the same.', Comment = '%1, %2';
            begin
                if "BET FN Replenish From Zone" <> '' then begin
                    TestField("BET FN Replenish");
                    if "BET FN Replenish From Zone" = Code then
                        Error(ElementsAreTheSameErr, FieldCaption("BET FN Replenish From Zone"), FieldCaption(Code));
                end;
            end;
        }
        field(5232695; "BET FN 2MP Target Zone"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = '2 Step Multip. Taget Zone';
            Description = 'FN WHS Multipicking 2 Step';
            ToolTip = 'Specifies "2 Step Multip. Taget Zone".';
        }
    }
}
