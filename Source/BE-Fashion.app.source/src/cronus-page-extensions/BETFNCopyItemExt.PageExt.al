/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079252 "BET FN Copy Item Ext" extends "Copy Item"
{
    // [copy-item]

    layout
    {
        // hide cronus field and add own field with own caption and triggers
        modify(ItemVariants)
        {
            Caption = 'All Variants';

            trigger OnAfterValidate()
            begin
                if Rec."Item Variants" then begin
                    Rec."BET FN Copy Only Colours" := false;
                    Rec."BET FN Copy Selected Variants" := false;
                end;
                CheckResetCopyColourPosition();
            end;
        }

        addafter(ItemVariants)
        {
            field("BET FN Copy Selected Variants"; Rec."BET FN Copy Selected Variants")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if the selected variants will be copied.';

                trigger OnValidate()
                begin
                    if Rec."BET FN Copy Selected Variants" then begin
                        Rec."BET FN Copy Only Colours" := false;
                        Rec."Item Variants" := false;
                    end;
                    CheckResetCopyColourPosition();
                end;
            }
            field("BET FN Copy Only Colours"; Rec."BET FN Copy Only Colours")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if only colours will be copied.';

                trigger OnValidate()
                begin
                    if Rec."BET FN Copy Only Colours" then begin
                        Rec."Item Variants" := false;
                        Rec."BET FN Copy Selected Variants" := false;
                    end;
                    CheckResetCopyColourPosition();
                end;
            }
        }
        addlast(General)
        {
            field("BET FN Copy Fashion Documents"; Rec."BET FN Copy Fashion Documents")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if the external documents will be copied.';
            }
            field("BET FN Copy Washing Labels"; Rec."BET FN Copy Washing Labels")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if the washing labels will be copied.';
            }
            field("BET FN Copy Model Property"; Rec."BET FN Copy Model Property")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if the model properties will be copied.';
            }
        }
        addlast(Extended)
        {
            field("BET FN Copy Process Chain"; Rec."BET FN Copy Process Chain")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if the process chain will be copied.';
            }
            field("BET FN Copy Colour Position"; Rec."BET FN Copy Colour Position")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if the colour positions will be copied.';
                Editable = ColourPositionEditable;

                trigger OnValidate()
                begin
                    CheckResetColourMatrix();
                end;
            }
            field("BET FN Copy Colour Matrix"; Rec."BET FN Copy Colour Matrix")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if the colour matrix will be copied.';
                Editable = ColourMatrixEditable;
            }

        }
        addafter(Extended)
        {
            part("BET FN CopyItemSubform"; "BET FN Copy Item Subpage Ext")
            {
                ApplicationArea = All;
                Editable = false;
                Enabled = true;
                SubPageLink = "Item No." = field("Source Item No.");
                Caption = 'Item Variant Selection';
                ShowFilter = true;
            }
        }
    }

    trigger OnClosePage()
    begin
        Rec."BET FN Selected Variants Fltr" := CopyStr(CurrPage."BET FN CopyItemSubform".Page.GetSelectionFilter(), 1, MaxStrLen(Rec."BET FN Selected Variants Fltr"));
    end;

    trigger OnAfterGetRecord()
    begin
        CheckResetCopyColourPosition();
    end;

    var
        ColourMatrixEditable: Boolean;
        ColourPositionEditable: Boolean;

    /// <summary>
    /// Check Copy Colour Position. If no Colours are copied, reset copy colour position flag.
    /// Set Colour Position (not) editable.
    /// </summary>
    local procedure CheckResetCopyColourPosition()
    var
        ColoursAreCopied: Boolean;
    begin
        ColoursAreCopied := Rec."BET FN Copy Only Colours" or Rec."BET FN Copy Selected Variants" or Rec."Item Variants";
        ColourPositionEditable := ColoursAreCopied;

        if Rec."BET FN Copy Colour Position" then
            Rec."BET FN Copy Colour Position" := ColoursAreCopied;

        CheckResetColourMatrix();
    end;

    /// <summary>
    /// Reset Colour Matrix Flag, if no Colour Position is copied.
    /// Set Colour Matrix (not) editable.
    /// </summary>
    local procedure CheckResetColourMatrix()
    begin
        ColourMatrixEditable := Rec."BET FN Copy Colour Position";
        if Rec."BET FN Copy Colour Matrix" then
            Rec."BET FN Copy Colour Matrix" := Rec."BET FN Copy Colour Position";
    end;

}
