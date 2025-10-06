/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407842 "BET FN Assembly Line Ext" extends "Assembly Line"
{
    //                                                 - VerifyFashionAttributes_FN
    //                                                 - GetItemVariant_FN
    //                                                 - GetUnitPrice_FN
    //                                                 - GetEAN
    fields
    {
        field(5079200; "BET FN Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("No."));
            ToolTip = 'Specifies the Colour.';
            trigger OnValidate()
            var
                AssemblyLineFunctions_LC: Codeunit "BET FN Assembly Line Functions";
            begin
                AssemblyLineFunctions_LC.VerifyFashionAttributes_FN(Rec, FieldNo("BET FN Colour"));
            end;
        }
        field(5079201; "BET FN Colour Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("No."),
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
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("No."));
            ToolTip = 'Specifies the Size Run.';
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
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("BET FN Size Run"));
            ToolTip = 'Specifies the Size.';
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
            Caption = 'EAN Code';
            TableRelation = "BET FN EAN".Code where("Item No." = field("No."),
                                            "Colour Code" = field("BET FN Colour"),
                                            "Size Run" = field("BET FN Size Run"),
                                            Size = field("BET FN Size"));
            ValidateTableRelation = false;
            ToolTip = 'Specifies the EAN Code.';
            ObsoleteState = Pending;
            ObsoleteReason = '#38558: replaced by BET FN GTIN Code. Switch to the new field immediately.';
            ObsoleteTag = '26.3';
            trigger OnValidate()
            var
                AssemblyLine_LT: Record "Assembly Line";
                EAN_LT: Record "BET FN EAN";
                FashionCheckMgt_LC: Codeunit "BET FN Fashion Check Mgt";
            begin
                TestField(Type, Type::Item);
                if ("BET FN EAN Code" <> '') and ("BET FN EAN Code" <> xRec."BET FN EAN Code") then begin
#pragma warning disable AL0432                    
                    FashionCheckMgt_LC.CheckEANCode("BET FN EAN Code", true);
#pragma warning restore AL0432                    
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
                    EAN_LT.Get("BET FN EAN Code");
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension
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

        field(5079206; "BET FN GTIN Code"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'GTIN', Locked = true;
            TableRelation = "Item Reference"."Reference No." where(
                                            "Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"),
                                            "Item No." = field("No."),
                                            "BET FN Colour" = field("BET FN Colour"),
                                            "BET FN Size Run" = field("BET FN Size Run"),
                                            "BET FN Size" = field("BET FN Size"));
            ValidateTableRelation = false;
            ToolTip = 'Specifies the GTIN Code.';

            trigger OnValidate()
            var
                AssemblyLine: Record "Assembly Line";
                ItemReference: Record "Item Reference";
                BETFNFashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
            begin
                TestField(Type, Type::Item);
                if (Rec."BET FN GTIN Code" <> '') and (Rec."BET FN GTIN Code" <> xRec."BET FN GTIN Code") then begin
                    BETFNFashionCheckMgt.CheckGTINCode(Rec."BET FN GTIN Code", true);

                    ItemReference.Reset();
                    ItemReference.BETFNSetGTINReferenceTypeFilter();
                    ItemReference.SetRange("Reference No.", Rec."BET FN GTIN Code");

#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
                    ItemReference.FindFirst();  // must exist
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension

                    case ItemReference."Reference Type" of
                        "Item Reference Type"::"BET FN GTIN":
                            begin
                                AssemblyLine := Rec;
                                Rec.Validate("No.", ItemReference."Item No.");
                                Rec.Validate("Variant Code", ItemReference."Variant Code");
                                Rec."BET FN GTIN Code" := AssemblyLine."BET FN GTIN Code";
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
                if ("No." <> '') then
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
                    Item_LT.Get("No.");
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension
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
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
                    if Item_LT.Find('-') and (Item_LT.Next() = 0) then
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension
                        Validate("No.", Item_LT."No.")
                    else
                        Error(NoIsNotUniqueErr);
                end;
            end;
        }
    }
}
