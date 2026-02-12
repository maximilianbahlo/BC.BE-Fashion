/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5138671 "BET FN Colour Position"
{
    Caption = 'Colour Position';
    DrillDownPageId = "BET FN Colour Position";
    LookupPageId = "BET FN Colour Position";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Colour Position" = rid,
                      tabledata "BET FN Colour Position Text" = rid,
                      tabledata "Item" = r;

    fields
    {
        field(1; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(2; "Colour Position"; Code[10])
        {
            Caption = 'Colour Position';
            ToolTip = 'Specifies the Colour Position.';
        }
        field(3; Description; Text[25])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(4; Material; Code[10])
        {

            CalcFormula = lookup("BET FN Model Property".Value where(Type = const(Material),
                                                               "Item No." = field("Item No."),
                                                               "Colour Position" = field("Colour Position")));
            Caption = 'Material';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Material.';
        }
        field(5; "No. of Textlines"; Integer)
        {

            BlankZero = true;
            CalcFormula = count("BET FN Colour Position Text" where("Item No." = field("Item No."),
                                                              "Colour Position" = field("Colour Position")));
            Caption = 'No. of Textlines';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of Textlines.';
        }
    }

    keys
    {
        key(Key1; "Item No.", "Colour Position")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        ColourPosText_LT: Record "BET FN Colour Position Text";
    begin
        ColourPosText_LT.Reset();
        ColourPosText_LT.SetRange("Item No.", "Item No.");
        ColourPosText_LT.SetRange("Colour Position", "Colour Position");
        ColourPosText_LT.DeleteAll();
    end;

    trigger OnRename()
    begin
        Error(YouCanOnlyDeleteErr);
    end;

    var
        YouCanOnlyDeleteErr: Label 'You only can delete record and insert a new.';

    /// <summary>
    /// CopyPositionsFormItem.
    /// </summary>
    /// <param name="ItemNo_P">VAR Code[20].</param>
    [Obsolete('Pending removal. Unused procedure', '25.1')]
    procedure CopyPositionsFormItem(var ItemNo_P: Code[20])
    var
        ColourPosition2_LT: Record "BET FN Colour Position";
        ColourPosition_LT: Record "BET FN Colour Position";
        ColourPositionText2_LT: Record "BET FN Colour Position Text";
        ColourPositionText_LT: Record "BET FN Colour Position Text";
        Item_LT: Record Item;
        ConfirmManagement: Codeunit "Confirm Management";
        ColourPositionsWillBeDeletedQst: Label 'There are colour positions for this item, which will be deleted. Continue?';
    begin
        Item_LT.Reset();
        if Page.RunModal(0, Item_LT) = Action::LookupOK then begin
            if Item_LT."No." = ItemNo_P then
                exit;

            ColourPosition_LT.Reset();
            ColourPosition_LT.SetRange("Item No.", ItemNo_P);
            if not ColourPosition_LT.IsEmpty() then
                if ConfirmManagement.GetResponse(ColourPositionsWillBeDeletedQst, false) then begin
                    ColourPosition_LT.DeleteAll(true);
                    Commit();
                end else
                    exit;

            ColourPosition2_LT.Reset();
            ColourPosition2_LT.SetRange("Item No.", Item_LT."No.");
            if ColourPosition2_LT.Find('-') then
                repeat
                    ColourPosition_LT := ColourPosition2_LT;
                    ColourPosition_LT."Item No." := ItemNo_P;
                    ColourPosition_LT.Insert();

                    ColourPositionText2_LT.Reset();
                    ColourPositionText2_LT.SetRange("Item No.", ColourPosition2_LT."Item No.");
                    ColourPositionText2_LT.SetRange("Colour Position", ColourPosition2_LT."Colour Position");
                    if ColourPositionText2_LT.Find('-') then
                        repeat
                            ColourPositionText_LT := ColourPositionText2_LT;
                            ColourPositionText_LT."Item No." := ItemNo_P;
                            ColourPositionText_LT.Insert();

                        until ColourPositionText2_LT.Next() = 0;
                until ColourPosition2_LT.Next() = 0;
        end else
            Error(YouCanOnlyDeleteErr);
    end;
}

