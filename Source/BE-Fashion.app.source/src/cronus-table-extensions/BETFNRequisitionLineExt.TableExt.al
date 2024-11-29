/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232692 "BET FN Requisition Line Ext" extends "Requisition Line"
{
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // beterna CLI 22.05.19 Upgrade BC140RTM: - Code aus Validate-Trigger von Feld "No." in Fkt. CopyFromItem ausgelagert
    // beterna KWE 05.08.2019 - Fkt. "GetVariant_FN", "CheckChangeOK_FN", "GetEANValues_FN", "GetEANCode_FN" in COD5138707 ausgelagert
    // beterna KWE 08.08.2019 - Vendor Item No. - OnValidate() in COD5407628 ausgelagert
    // beterna KWE 22.08.2019 - Variant Code - OnValidate() in COD5407628 ausgelagert

    fields
    {
        modify("Custom Sorting Order")
        {
            Caption = 'Custom Sorting Order';
        }
        field(5079204; "BET FN Identification Nos Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Ident Numbers Type';
            OptionCaption = 'Default,Single Ident,Group Ident,EAN';
            OptionMembers = Default,"Single Ident","Group Ident",EAN;

            trigger OnValidate()
            var
                Item_LT: Record Item;
            begin
                if ("No." <> '') then begin
                    BETFNGetItem(Item_LT, "No.");
                    TestField("BET FN Identification Nos Type", Item_LT."BET FN Identification Nos Type");
                end;
            end;
        }
        field(5079205; "BET FN Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = if (Type = const(Item),
                                "No." = filter(<> '')) "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("No."))
            else
            if (Type = const(Item),
                                         "No." = filter(= '')) "BET FN Size Runs Total";
            ToolTip = 'Specifies the Size Run.';
            trigger OnValidate()
            var
                SizesAssi_LT: Record "BET FN Sizes Assigned";
                RequisitionLineFunctions_LC: Codeunit "BET FN Requisition Line Funcs";
            begin
                if "BET FN Size Run" <> '' then begin
                    SizesAssi_LT.Reset();
                    SizesAssi_LT.SetRange("Size Run", "BET FN Size Run");
                    if SizesAssi_LT.Find('-') and (SizesAssi_LT.Next() = 0) then
                        Validate("BET FN Size", SizesAssi_LT.Size);
                end;
                RequisitionLineFunctions_LC.GetVariant_FN(Rec);
                RequisitionLineFunctions_LC.CheckChangeOK_FN(Rec, xRec);
            end;
        }
        field(5079207; "BET FN Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("BET FN Size Run"));
            ToolTip = 'Specifies the Size.';
            trigger OnValidate()
            var
                RequisitionLineFunctions_LC: Codeunit "BET FN Requisition Line Funcs";
            begin
                RequisitionLineFunctions_LC.GetVariant_FN(Rec);
                RequisitionLineFunctions_LC.CheckChangeOK_FN(Rec, xRec);
            end;
        }
        field(5079215; "BET FN Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            TableRelation = if (Type = const(Item),
                                "No." = filter(<> '')) "BET FN Colours Assigned"."Colour Code" where("Item No." = field("No."))
            else
            if (Type = const(Item),
                                         "No." = filter(= '')) "BET FN Colour";
            ToolTip = 'Specifies the Colour.';
            trigger OnValidate()
            var
                RequisitionLineFunctions_LC: Codeunit "BET FN Requisition Line Funcs";
            begin
                RequisitionLineFunctions_LC.GetVariant_FN(Rec);
                RequisitionLineFunctions_LC.CheckChangeOK_FN(Rec, xRec);
            end;
        }
        field(5079217; "BET FN Lot Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Lot Code';
            TableRelation = "BET FN Lot Header"."Lot Code" where("Item No." = field("No."));
        }
        field(5079220; "BET FN EAN Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
            TableRelation = "Item Identifier".Code where("Item No." = field("No."));
            ValidateTableRelation = false;

            trigger OnValidate()
            var
                RequisitionLineFunctions_LC: Codeunit "BET FN Requisition Line Funcs";
            begin
                if "BET FN EAN Code" <> '' then
                    RequisitionLineFunctions_LC.GetEANValues_FN("BET FN EAN Code", Rec);
            end;
        }
    }

    /// <summary>
    /// BETFNGetItem.
    /// </summary>
    /// <param name="Item_PT">VAR Record Item.</param>
    /// <param name="ItemNo_P">Code[20].</param>
    procedure BETFNGetItem(var Item_PT: Record Item; ItemNo_P: Code[20])
    begin
        if ItemNo_P <> '' then
            Item_PT.Get(ItemNo_P);
    end;
}
