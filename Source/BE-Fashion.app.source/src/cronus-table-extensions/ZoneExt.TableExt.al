/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232670 "Zone Ext" extends Zone
{
    // Fashion WHS
    // FN WHS Multipicking 2 Step FL 07.04.16 Feld 5232695
    // 
    // BEDAV FL 14.04.16 BinIsMultiPicking
    // beterna KWE 26.08.2019 - "BinIsMultiPicking_FN" in COD5232573 ausgelagert

    fields
    {
        field(5232650; "Fixed"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Fixed';
            Description = 'FN WHS';
        }
        field(5232651; "Picking Zone"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Picking Zone';
            Description = 'FN WHS';
        }
        field(5232652; "Reserve Zone"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Reserve Zone';
            Description = 'FN WHS';
        }
        field(5232653; "Short Name"; Text[15])
        {
            DataClassification = CustomerContent;
            Caption = 'MDE Short Name';
            Description = 'FN WHS';
        }
        field(5232654; Replenish; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Replenish';
            Description = 'FN WHS';

            trigger OnValidate()
            begin
                if Replenish then
                    Validate("Replenish from Location", "Location Code")
                else
                    Validate("Replenish from Location", '');
            end;
        }
        field(5232655; "Replenish from Location"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Replenish from Location';
            Description = 'FN WHS';
            Editable = false;

            trigger OnValidate()
            begin
                if "Replenish from Location" <> '' then begin
                    TestField(Replenish);

                    // Aktuell, da die Nachsortierung nur für den gleichen Lagerort realisiert ist...
                    TestField("Replenish from Location", "Location Code");
                end else
                    Validate("Replenish from Zone", '');
            end;
        }
        field(5232656; "Replenish from Zone"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Nachsortierung aus Zone';
            Description = 'FN WHS';
            TableRelation = Zone.Code WHERE ("Location Code" = FIELD ("Replenish from Location"));

            trigger OnValidate()
            var
                ElementsAreTheSameErr: Label '%1 and %2 are the same.', Comment = '%1, %2';
            begin
                if "Replenish from Zone" <> '' then begin
                    TestField(Replenish);
                    if "Replenish from Zone" = Code then
                        Error(ElementsAreTheSameErr, FieldCaption("Replenish from Zone"), FieldCaption(Code));
                end;
            end;
        }
        field(5232695; "2 Step Multip. Taget Zone"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = '2 Step Multip. Taget Zone';
            Description = 'FN WHS Multipicking 2 Step';
        }
    }
}
