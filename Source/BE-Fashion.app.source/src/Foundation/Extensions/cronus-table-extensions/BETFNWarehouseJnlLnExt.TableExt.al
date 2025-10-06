/// <summary>
/// [cronus-table-extensions]
/// Modules:
/// </summary>
tableextension 5232683 "BET FN Warehouse Jnl Ln Ext" extends "Warehouse Journal Line"
{
    fields
    {
        field(5232650; "BET FN Vendor Item No"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item No.';
            TableRelation = Item."Vendor Item No.";
            ObsoleteState = Removed;
            ObsoleteReason = '#29271 Removed - field will be replaced with field BET FN Vendor Item No 50';
            ObsoleteTag = '23.1';
        }
        field(5232655; "BET FN Vendor Item No 50"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item No.';
        }
        field(5232651; "BET FN EAN"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
            ToolTip = 'Specifies the EAN.';
            ObsoleteState = Pending;
            ObsoleteReason = '#38558: replaced by BET FN GTIN. Switch to the new field immediately.';
            ObsoleteTag = '26.3';
            trigger OnValidate()
            var
                EAN_LT: Record "BET FN EAN";
            begin
                // Fashion WHS...
                if "BET FN EAN" <> '' then begin
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
                    if EAN_LT.Get("BET FN EAN") then begin
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension
                        Validate("Item No.", EAN_LT."Item No.");
                        Validate("Variant Code", EAN_LT."Variant Code");
                    end;
                end else begin
                    Validate("Variant Code", '');
                    Validate("Item No.", '');
                end;
            end;
        }
        field(5232663; "BET FN GTIN"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'GTIN', Locked = true;
            ToolTip = 'Specifies the GTIN.';

            trigger OnValidate()
            var
                ItemReference: Record "Item Reference";
            begin
                if Rec."BET FN GTIN" <> '' then begin
                    ItemReference.Reset();
                    ItemReference.BETFNSetGTINReferenceTypeFilter();
                    ItemReference.SetRange("Reference No.", Rec."BET FN GTIN");

#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
                    if ItemReference.FindFirst() then begin
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension
                        Rec.Validate("Item No.", ItemReference."Item No.");
                        Rec.Validate("Variant Code", ItemReference."Variant Code");
                    end;
                end else begin
                    Rec.Validate("Variant Code", '');
                    Rec.Validate("Item No.", '');
                end;
            end;
        }
        field(5232652; "BET FN Item Category Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Code';
            TableRelation = "Item Category";
            ToolTip = 'Specifies the Item Category Code.';
        }
        field(5232653; "BET FN Item Ledger Entry No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Item Ledger Entry No.';
            TableRelation = "Item Ledger Entry";
        }
        field(5232654; "BET FN Item No 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. 2';
            ToolTip = 'Specifies the Item No. 2.';
            trigger OnLookup()
            var
                Item_LT: Record Item;
            begin
                // Fashion WHS...
                if "Item No." <> '' then
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
                    Item_LT.Get("Item No.");
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension

                if Page.RunModal(0, Item_LT) = Action::LookupOK then
                    Validate("BET FN Item No 2", Item_LT."No. 2");
            end;

            trigger OnValidate()
            var
                Item_LT: Record Item;
                NoIsNotUniqueErr: Label 'No. 2 is not unique.';
            begin
                // Fashion WHS...
                if "BET FN Item No 2" <> '' then begin
                    Item_LT.Reset();
                    Item_LT.SetCurrentKey("No. 2");
                    Item_LT.SetRange("No. 2", "BET FN Item No 2");
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
                    if Item_LT.Find('-') and (Item_LT.Next() = 0) then
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension
                        Validate("Item No.", Item_LT."No.")
                    else
                        Error(NoIsNotUniqueErr);
                end;
            end;
        }
        field(5232660; "BET FN Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
            trigger OnValidate()
            var
                WhseJnlLineFunctions_LC: Codeunit "BET FN Warehouse Jnl Ln Funcs";
            begin
                // Fashion WHS...
                WhseJnlLineFunctions_LC.VerifyFashionAttributes_FN(Rec, FieldNo("BET FN Size Run"));
            end;
        }
        field(5232661; "BET FN Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("BET FN Size Run"));
            ToolTip = 'Specifies the Size.';
            trigger OnValidate()
            var
                WhseJnlLineFunctions_LC: Codeunit "BET FN Warehouse Jnl Ln Funcs";
            begin
                // Fashion WHS...
                WhseJnlLineFunctions_LC.VerifyFashionAttributes_FN(Rec, FieldNo("BET FN Size"));
            end;
        }
        field(5232662; "BET FN Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
            trigger OnValidate()
            var
                WhseJnlLineFunctions_LC: Codeunit "BET FN Warehouse Jnl Ln Funcs";
            begin
                // Fashion WHS...
                WhseJnlLineFunctions_LC.VerifyFashionAttributes_FN(Rec, FieldNo("BET FN Colour"));
            end;
        }
        field(5232670; "BET FN From Item Journal Line"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'From Item Journal Line';
        }
        field(5232671; "BET FN Container No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Container No.';
        }
    }

    keys
    {
    }
}
