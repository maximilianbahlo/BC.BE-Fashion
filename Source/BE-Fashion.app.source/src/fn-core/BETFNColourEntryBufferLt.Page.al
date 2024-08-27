/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5232599 "BET FN Colour Entry Buffer Lt"
{
    // BEDAV USC 16.10.15 Anpassungen an neues Farbdatenmodell

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Colour Entry Buffer';
    DeleteAllowed = false;
    InsertAllowed = false;
    LinksAllowed = false;
    ModifyAllowed = false;
    PageType = Worksheet;
    ShowFilter = false;
    SourceTable = "BET FN Colour Entry Buffer";
    SourceTableTemporary = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                Editable = false;
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                    Editable = false;
                    Visible = false;
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    ToolTip = 'Specifies the Colour Code.';
                    Editable = false;
                }
                field("Statistic Colour Code"; Rec."Statistic Colour Code")
                {
                    ToolTip = 'Specifies the Statistic Colour Code.';
                    Editable = false;
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ToolTip = 'Specifies the Colour Description.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Create New Colour")
            {
                Caption = 'Create New Colour';
                ToolTip = 'Create New Colour.';
                Image = New;
                ShortcutKey = 'Ctrl+F3';

                trigger OnAction()
                begin
                    CreateNewColour();
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        CurrPage.Editable(CurrPage.LookupMode());
    end;

    var
        ItemNo_G: Code[20];

    /// <summary>
    /// SetColours.
    /// </summary>
    /// <param name="ColourEntryBuffer_PT">VAR Record "BET FN Colour Entry Buffer".</param>
    procedure SetColours(var ColourEntryBuffer_PT: Record "BET FN Colour Entry Buffer")
    begin
        Rec.Reset();
        Rec.DeleteAll();

        ColourEntryBuffer_PT.Reset();
        if ColourEntryBuffer_PT.Find('-') then
            repeat
                Rec.Init();
                Rec.TransferFields(ColourEntryBuffer_PT);
                Rec.Insert();
            until ColourEntryBuffer_PT.Next() = 0;

        CurrPage.Update(false);
    end;

    /// <summary>
    /// GetColours.
    /// </summary>
    /// <param name="ColourEntryBuffer_PT">VAR Record "BET FN Colour Entry Buffer".</param>
    procedure GetColours(var ColourEntryBuffer_PT: Record "BET FN Colour Entry Buffer")
    begin
        ColourEntryBuffer_PT.Reset();
        ColourEntryBuffer_PT.DeleteAll();

        Rec.Reset();
        if Rec.Find('-') then
            repeat
                ColourEntryBuffer_PT.Init();
                ColourEntryBuffer_PT.TransferFields(Rec);
                ColourEntryBuffer_PT.Insert();
            until Rec.Next() = 0;
    end;

    /// <summary>
    /// CreateNewColour.
    /// </summary>
    procedure CreateNewColour()
    var
        Colour_L: Code[35];
    begin
        Rec.Reset();
        if Rec.FindLast() then
            Colour_L := IncStr(Rec."Colour Code")
        else
            Colour_L := '01';

        Rec.Init();
        Rec."Item No." := ItemNo_G;
        Rec."Colour Code" := Colour_L;
        Rec.Insert();

        CurrPage.Update(false);
    end;

    /// <summary>
    /// SetItem.
    /// </summary>
    /// <param name="ItemNo_P">Code[20].</param>
    procedure SetItem(ItemNo_P: Code[20])
    begin
        ItemNo_G := ItemNo_P;
    end;

    /// <summary>
    /// SetOrderNo.
    /// </summary>
    /// <param name="OrderNo_P">Code[20].</param>
    [Obsolete('#33100 Pending removal - procedure will be removed in future', '24.4')]
    procedure SetOrderNo(OrderNo_P: Code[20])
    begin
        //OrderNo_G := OrderNo_P;
    end;
}

