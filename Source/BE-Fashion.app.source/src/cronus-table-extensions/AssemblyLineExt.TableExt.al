/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407842 "Assembly Line Ext" extends "Assembly Line"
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
        field(5079200; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour';
            Description = 'FN BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("No."));

            trigger OnValidate()
            var
                AssemblyLineFunctions_LC: Codeunit "Assembly Line Functions";
            begin
                AssemblyLineFunctions_LC.VerifyFashionAttributes_FN(Rec, FieldNo(Colour));
            end;
        }
        field(5079201; "Colour Description"; Text[50])
        {

            CalcFormula = Lookup ("Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("No."),
                                                                                "Colour Code" = FIELD(Colour)));
            Caption = 'Colour Description';
            Description = 'FN BEDAV USC 15.10.15 Text30 => Text50';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079202; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run';
            Description = 'FN';
            TableRelation = "Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("No."));

            trigger OnValidate()
            var
                AssemblyLineFunctions_LC: Codeunit "Assembly Line Functions";
            begin
                AssemblyLineFunctions_LC.VerifyFashionAttributes_FN(Rec, FieldNo("Size Run"));
            end;
        }
        field(5079203; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
            Description = 'FN';
            TableRelation = "Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));

            trigger OnValidate()
            var
                AssemblyLineFunctions_LC: Codeunit "Assembly Line Functions";
            begin
                AssemblyLineFunctions_LC.VerifyFashionAttributes_FN(Rec, FieldNo(Size));
            end;
        }
        field(5079204; "EAN-Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN-Code';
            Description = 'FN';
            TableRelation = EAN.Code WHERE("Item No." = FIELD("No."),
                                            "Colour Code" = FIELD(Colour),
                                            "Size Run" = FIELD("Size Run"),
                                            Size = FIELD(Size));
            ValidateTableRelation = false;

            trigger OnValidate()
            var
                EAN_LT: Record EAN;
                AssemblyLine_LT: Record "Assembly Line";
                FashionCheckMgt_LC: Codeunit "Fashion Check Mgt.";
            begin
                TestField(Type, Type::Item);
                if ("EAN-Code" <> '') and ("EAN-Code" <> xRec."EAN-Code") then begin
                    FashionCheckMgt_LC.CheckEANCode("EAN-Code", true);
                    EAN_LT.Get("EAN-Code");
                    case EAN_LT."EAN Type" of
                        EAN_LT."EAN Type"::"Item Variant":
                            begin
                                AssemblyLine_LT := Rec;
                                Validate("No.", EAN_LT."Item No.");
                                Validate("Variant Code", EAN_LT."Variant Code");
                                "EAN-Code" := AssemblyLine_LT."EAN-Code";
                            end;
                    end;
                end;
            end;
        }
        field(5079205; "Item No. 2"; Code[20])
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
                    Validate("Item No. 2", Item_LT."No. 2");
            end;

            trigger OnValidate()
            var
                Item_LT: Record Item;
                NoIsNotUniqueErr: Label 'No. 2 is not unique.';
            begin
                if "Item No. 2" <> '' then begin
                    Item_LT.Reset();
                    Item_LT.SetCurrentKey("No. 2");
                    Item_LT.SetRange("No. 2", "Item No. 2");
                    if Item_LT.Find('-') and (Item_LT.Next() = 0) then
                        Validate("No.", Item_LT."No.")
                    else
                        Error(NoIsNotUniqueErr);
                end;
            end;
        }
    }
}
