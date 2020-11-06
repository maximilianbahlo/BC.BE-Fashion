/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407841 "Assembly Header Ext" extends "Assembly Header"
{
    // BEDAV SF 20.03.15 new fields 5079200..5079205, new fkt VerifyFashionAttributes_FN, GetItemVariant_FN
    // BEDAV SF 26.03.15 Anp. Montagezeilen aufbauen
    // BEDAV LT 27.05.15 Validate No.2
    // BEDAV LT 30.06.15 LookUp No. 2
    // BEDAV USC 15.10.15 Anpassung an neues Farbdatenmodell
    // BEDAV USC 14.07.16 Beschreibung von Variante nur holen, wenn diese auch gefüllt ist (Ticket 715)
    // beterna CLI 05.08.19 Code-Isolierung: - FN-Funktionen in COD5138728 "Assembly Header Functions" ausgelagert, Funktionsaufrufe angepasst:
    //                                               - VerifyFashionAttributes_FN
    //                                               - GetItemVariant_FN
    //                                               - GetEAN_FN
    // beterna KWE 23.08.2019 - Quantity - OnValidate(), Variant Code - OnValidate() in COD5232643 ausgelagert
    // beterna KWE 02.09.2019 - "ReplaceLinesFromBOM", Location Code - OnValidate(), Variant Code - OnValidate() in COD5232643 ausgelagert
    // beterna KWE 03.09.2019 - Item No. - OnValidate() in COD5232643 ausgelagert
    // beterna KWE 06.01.2020 - Events aus BC15CU2 eingebaut

    fields
    {
        field(5079200; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour';
            Description = 'FN BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            var
                AssemblyHeaderFunctions_LC: Codeunit "Assembly Header Functions";
            begin
                AssemblyHeaderFunctions_LC.VerifyFashionAttributes_FN(Rec, FieldNo(Colour));
            end;
        }
        field(5079201; "Colour Description"; Text[50])
        {

            CalcFormula = Lookup ("Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("Item No."),
                                                                                "Colour Code" = FIELD(Colour)));
            Caption = 'Colour Decription';
            Description = 'FN BEDAV USC 15.10.15 Text30 => Text50';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079202; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run';
            Description = 'FN';
            TableRelation = "Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            var
                AssemblyHeaderFunctions_LC: Codeunit "Assembly Header Functions";
            begin
                AssemblyHeaderFunctions_LC.VerifyFashionAttributes_FN(Rec, FieldNo("Size Run"));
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
                AssemblyHeaderFunctions_LC: Codeunit "Assembly Header Functions";
            begin
                AssemblyHeaderFunctions_LC.VerifyFashionAttributes_FN(Rec, FieldNo(Size));
            end;
        }
        field(5079204; "EAN-Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN-Code';
            Description = 'FN';
            TableRelation = EAN.Code WHERE("Item No." = FIELD("Item No."),
                                            "Colour Code" = FIELD(Colour),
                                            "Size Run" = FIELD("Size Run"),
                                            Size = FIELD(Size));
            ValidateTableRelation = false;

            trigger OnValidate()
            var
                EAN_LT: Record EAN;
                AssemblyHeader_LT: Record "Assembly Header";
                FashionCheckMgt_LC: Codeunit "Fashion Check Mgt.";
            begin
                if ("EAN-Code" <> '') and ("EAN-Code" <> xRec."EAN-Code") then begin
                    FashionCheckMgt_LC.CheckEANCode("EAN-Code", true);
                    EAN_LT.Get("EAN-Code");
                    case EAN_LT."EAN Type" of
                        EAN_LT."EAN Type"::"Item Variant":
                            begin
                                AssemblyHeader_LT := Rec;
                                Validate("No.", EAN_LT."Item No.");
                                Validate("Variant Code", EAN_LT."Variant Code");
                                "EAN-Code" := AssemblyHeader_LT."EAN-Code";
                            end;
                    end;
                end;
            end;
        }
        field(5079205; "Item No. 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. 2';
            Description = 'FN BEDAV SF 20.03.15';

            trigger OnLookup()
            var
                Item_LT: Record Item;
            begin
                Item_LT.Reset();
                if ("Item No." <> '') then
                    Item_LT.Get("Item No.");   // BEDAV LT 30.06.15  "Item No." statt "No."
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
                        Validate("Item No.", Item_LT."No.")   //BEDAV LT 27.05.15 "Item No." statt "No."
                    else
                        Error(NoIsNotUniqueErr);
                end;
            end;
        }
    }
}
