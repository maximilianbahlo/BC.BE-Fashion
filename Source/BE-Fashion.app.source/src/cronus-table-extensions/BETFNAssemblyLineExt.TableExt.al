/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407842 "BET FN Assembly Line Ext" extends "Assembly Line"
{
    // BEDAV SF 20.03.15 new fields 5079200..5079205, new fkt VerifyFashionAttributes_FN, GetItemVariant_FN, GetUnitPrice_FN
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // beterna CLI 22.07.19 Fkt. IsInventoriableItem aus zukünftigem Release eingefügt
    // beterna CLI 05.08.19 Code-Isolierung: - FN-Funktionen in COD5079418 "Assembly Line Functions" ausgelagert, Funktionsaufrufe angepasst:
    //                                                 - VerifyFashionAttributes_FN
    //                                                 - GetItemVariant_FN
    //                                                 - GetUnitPrice_FN
    //                                                 - GetEAN
    // beterna KWE 22.08.2019 - CopyFromItem() FN-Code, Location Code - OnValidate(), Variant Code - OnValidate() in COD5232644 ausgelagert
    fields
    {
        field(5079200; "BET FN Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour';
            Description = 'FN BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("No."));

            trigger OnValidate()
            var
                AssemblyLineFunctions_LC: Codeunit "BET FN Assembly Line Functions";
            begin
                AssemblyLineFunctions_LC.VerifyFashionAttributes_FN(Rec, FieldNo("BET FN Colour"));
            end;
        }
        field(5079201; "BET FN Colour Description"; Text[50])
        {

            CalcFormula = Lookup("BET FN Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("No."),
                                                                                "Colour Code" = FIELD("BET FN Colour")));
            Caption = 'Colour Description';
            Description = 'FN BEDAV USC 15.10.15 Text30 => Text50';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079202; "BET FN Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run';
            Description = 'FN';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("No."));

            trigger OnValidate()
            var
                AssemblyLineFunctions_LC: Codeunit "BET FN Assembly Line Functions";
            begin
                AssemblyLineFunctions_LC.VerifyFashionAttributes_FN(Rec, FieldNo("BET FN Size Run"));
            end;
        }
        field(5079203; "BET FN Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
            Description = 'FN';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("BET FN Size Run"));

            trigger OnValidate()
            var
                AssemblyLineFunctions_LC: Codeunit "BET FN Assembly Line Functions";
            begin
                AssemblyLineFunctions_LC.VerifyFashionAttributes_FN(Rec, FieldNo("BET FN Size"));
            end;
        }
        field(5079204; "BET FN EAN Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN-Code';
            Description = 'FN';
            TableRelation = "BET FN EAN".Code WHERE("Item No." = FIELD("No."),
                                            "Colour Code" = FIELD("BET FN Colour"),
                                            "Size Run" = FIELD("BET FN Size Run"),
                                            Size = FIELD("BET FN Size"));
            ValidateTableRelation = false;

            trigger OnValidate()
            var
                EAN_LT: Record "BET FN EAN";
                AssemblyLine_LT: Record "Assembly Line";
                FashionCheckMgt_LC: Codeunit "BET FN Fashion Check Mgt";
            begin
                TestField(Type, Type::Item);
                if ("BET FN EAN Code" <> '') and ("BET FN EAN Code" <> xRec."BET FN EAN Code") then begin
                    FashionCheckMgt_LC.CheckEANCode("BET FN EAN Code", true);
                    EAN_LT.Get("BET FN EAN Code");
                    case EAN_LT."EAN Type" of
                        EAN_LT."EAN Type"::"Item Variant":
                            begin
                                AssemblyLine_LT := Rec;
                                Validate("No.", EAN_LT."Item No.");
                                Validate("Variant Code", EAN_LT."Variant Code");
                                "BET FN EAN Code" := AssemblyLine_LT."BET FN EAN Code";
                            end;
                    end;
                end;
            end;
        }
        field(5079205; "BET FN Item No 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. 2';
            Description = 'FN';

            trigger OnLookup()
            var
                Item_LT: Record Item;
            begin
                Item_LT.Reset();
                if ("No." <> '') then
                    Item_LT.Get("No.");
                if Page.RunModal(0, Item_LT) = Action::LookupOK then
                    Validate("BET FN Item No 2", Item_LT."No. 2");
            end;

            trigger OnValidate()
            var
                Item_LT: Record Item;
                NoIsNotUniqueErr: Label 'No. 2 is not unique.';
            begin
                if "BET FN Item No 2" <> '' then begin
                    Item_LT.Reset();
                    Item_LT.SetCurrentKey("No. 2");
                    Item_LT.SetRange("No. 2", "BET FN Item No 2");
                    if Item_LT.Find('-') and (Item_LT.Next() = 0) then
                        Validate("No.", Item_LT."No.")
                    else
                        Error(NoIsNotUniqueErr);
                end;
            end;
        }
    }
}
