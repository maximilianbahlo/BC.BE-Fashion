/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5232599 "BET FN Colour Entry Buffer Lt"
{
    // BEDAV USC 16.10.15 Anpassungen an neues Farbdatenmodell

    ApplicationArea = All;
    UsageCategory = Administration;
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
        area(content)
        {
            repeater(Group)
            {
                Editable = false;
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Editable = false;
                    Visible = false;
                }
                field("Colour Code"; "Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Code.';
                    Editable = false;
                }
                field("Statistic Colour Code"; "Statistic Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Statistic Colour Code.';
                    Editable = false;
                }
                field("Colour Description"; "Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Neue Farbe")
            {
                ApplicationArea = All;
                Caption = 'Create New Colour';
                Tooltip = 'Create New Colour';
                Image = New;
                ShortCutKey = 'Ctrl+F3';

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
        OrderNo_G: Code[20];

    [Scope('OnPrem')]
    procedure SetColours(var ColourEntryBuffer_PT: Record "BET FN Colour Entry Buffer")
    begin
        Reset();
        DeleteAll();

        ColourEntryBuffer_PT.Reset();
        if ColourEntryBuffer_PT.Find('-') then
            repeat
                Init();
                TransferFields(ColourEntryBuffer_PT);
                Insert();
            until ColourEntryBuffer_PT.Next() = 0;

        CurrPage.Update(false);
    end;

    [Scope('OnPrem')]
    procedure GetColours(var ColourEntryBuffer_PT: Record "BET FN Colour Entry Buffer")
    begin
        ColourEntryBuffer_PT.Reset();
        ColourEntryBuffer_PT.DeleteAll();

        Reset();
        if Find('-') then
            repeat
                ColourEntryBuffer_PT.Init();
                ColourEntryBuffer_PT.TransferFields(Rec);
                ColourEntryBuffer_PT.Insert();
            until Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure CreateNewColour()
    var
        Colour_L: Code[35];
    begin
        Reset();
        if FindLast() then
            Colour_L := IncStr("Colour Code")
        else
            Colour_L := '01';

        Init();
        "Item No." := ItemNo_G;
        "Colour Code" := Colour_L;
        Insert();

        CurrPage.Update(false);
    end;

    [Scope('OnPrem')]
    procedure SetItem(ItemNo_P: Code[20])
    begin
        ItemNo_G := ItemNo_P;
    end;

    [Scope('OnPrem')]
    procedure SetOrderNo(OrderNo_P: Code[20])
    begin
        OrderNo_G := OrderNo_P;
    end;
}

