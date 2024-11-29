/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407841 "BET FN Assembly Header Ext" extends "Assembly Header"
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
        field(5079200; "BET FN Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
            trigger OnValidate()
            var
                AssemblyHeaderFunctions_LC: Codeunit "BET FN Assembly Header Funcs";
            begin
                AssemblyHeaderFunctions_LC.VerifyFashionAttributes_FN(Rec, FieldNo("BET FN Colour"));
            end;
        }
        field(5079201; "BET FN Colour Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field("BET FN Colour")));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Colour Description.';
        }
        field(5079202; "BET FN Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
            trigger OnValidate()
            var
                AssemblyHeaderFunctions_LC: Codeunit "BET FN Assembly Header Funcs";
            begin
                AssemblyHeaderFunctions_LC.VerifyFashionAttributes_FN(Rec, FieldNo("BET FN Size Run"));
            end;
        }
        field(5079203; "BET FN Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("BET FN Size Run"));
            ToolTip = 'Specifies the Size.';
            trigger OnValidate()
            var
                AssemblyHeaderFunctions_LC: Codeunit "BET FN Assembly Header Funcs";
            begin
                AssemblyHeaderFunctions_LC.VerifyFashionAttributes_FN(Rec, FieldNo("BET FN Size"));
            end;
        }
        field(5079204; "BET FN EAN Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
            TableRelation = "BET FN EAN".Code where("Item No." = field("Item No."),
                                            "Colour Code" = field("BET FN Colour"),
                                            "Size Run" = field("BET FN Size Run"),
                                            Size = field("BET FN Size"));
            ValidateTableRelation = false;
            ToolTip = 'Specifies the EAN Code.';
            trigger OnValidate()
            var
                AssemblyHeader_LT: Record "Assembly Header";
                EAN_LT: Record "BET FN EAN";
                FashionCheckMgt_LC: Codeunit "BET FN Fashion Check Mgt";
            begin
                if ("BET FN EAN Code" <> '') and ("BET FN EAN Code" <> xRec."BET FN EAN Code") then begin
                    FashionCheckMgt_LC.CheckEANCode("BET FN EAN Code", true);
                    EAN_LT.Get("BET FN EAN Code");
                    case EAN_LT."EAN Type" of
                        EAN_LT."EAN Type"::"Item Variant":
                            begin
                                AssemblyHeader_LT := Rec;
                                Validate("No.", EAN_LT."Item No.");
                                Validate("Variant Code", EAN_LT."Variant Code");
                                "BET FN EAN Code" := AssemblyHeader_LT."BET FN EAN Code";
                            end;
                    end;
                end;
            end;
        }
        field(5079205; "BET FN Item No 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. 2';
            ToolTip = 'Specifies the Item No. 2.';
            trigger OnLookup()
            var
                Item_LT: Record Item;
            begin
                Item_LT.Reset();
                if ("Item No." <> '') then
                    Item_LT.Get("Item No.");   // BEDAV LT 30.06.15  "Item No." statt "No."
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
                        Validate("Item No.", Item_LT."No.")   //BEDAV LT 27.05.15 "Item No." statt "No."
                    else
                        Error(NoIsNotUniqueErr);
                end;
            end;
        }
    }
}
