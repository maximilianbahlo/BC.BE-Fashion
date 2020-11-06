/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232692 "Requisition Line Ext" extends "Requisition Line"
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
        field(5079204; "Ident Numbers Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Ident Numbers Type';
            Description = 'FN';
            OptionCaption = 'Default,Single Ident,Group Ident,EAN';
            OptionMembers = Default,"Single Ident","Group Ident",EAN;

            trigger OnValidate()
            var
                Item_LT: Record "Item";
            begin
                if ("No." <> '') then begin
                    GetItem(Item_LT, "No.");
                    TestField("Ident Numbers Type", Item_LT."Ident Numbers Type");
                end;
            end;
        }
        field(5079205; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            Description = 'FN';
            TableRelation = IF (Type = CONST(Item),
                                "No." = FILTER(<> '')) "Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("No."))
            ELSE
            IF (Type = CONST(Item),
                                         "No." = FILTER(= '')) "Size Runs Total";

            trigger OnValidate()
            var
                SizesAssi_LT: Record "Sizes Assigned";
                RequisitionLineFunctions_LC: Codeunit "Requisition Line Functions";
            begin
                if "Size Run" <> '' then begin
                    SizesAssi_LT.Reset();
                    SizesAssi_LT.SetRange("Size Run", "Size Run");
                    if SizesAssi_LT.Find('-') and (SizesAssi_LT.Next() = 0) then
                        Validate(Size, SizesAssi_LT.Size);
                end;
                RequisitionLineFunctions_LC.GetVariant_FN(Rec);
                RequisitionLineFunctions_LC.CheckChangeOK_FN(Rec, xRec);
            end;
        }
        field(5079207; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
            Description = 'FN';
            TableRelation = "Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));

            trigger OnValidate()
            var
                RequisitionLineFunctions_LC: Codeunit "Requisition Line Functions";
            begin
                RequisitionLineFunctions_LC.GetVariant_FN(Rec);
                RequisitionLineFunctions_LC.CheckChangeOK_FN(Rec, xRec);
            end;
        }
        field(5079215; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'FN BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = IF (Type = CONST(Item),
                                "No." = FILTER(<> '')) "Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("No."))
            ELSE
            IF (Type = CONST(Item),
                                         "No." = FILTER(= '')) Colour;

            trigger OnValidate()
            var
                RequisitionLineFunctions_LC: Codeunit "Requisition Line Functions";
            begin
                RequisitionLineFunctions_LC.GetVariant_FN(Rec);
                RequisitionLineFunctions_LC.CheckChangeOK_FN(Rec, xRec);
            end;
        }
        field(5079217; "Lot Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Lot Code';
            Description = 'FN';
            TableRelation = "Lot Header"."Lot Code" WHERE("Item No." = FIELD("No."));
        }
        field(5079220; "EAN-Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
            Description = 'FN';
            TableRelation = "Item Identifier".Code WHERE("Item No." = FIELD("No."));
            ValidateTableRelation = false;

            trigger OnValidate()
            var
                RequisitionLineFunctions_LC: Codeunit "Requisition Line Functions";
            begin
                if "EAN-Code" <> '' then
                    RequisitionLineFunctions_LC.GetEANValues_FN("EAN-Code", Rec);
            end;
        }
    }

    [Scope('OnPrem')]
    procedure GetItem(var Item_PT: Record Item; ItemNo_P: Code[20])
    begin
        if ItemNo_P <> '' then
            Item_PT.Get(ItemNo_P);
    end;
}
