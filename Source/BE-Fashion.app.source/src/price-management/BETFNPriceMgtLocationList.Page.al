/// <summary>
/// [price-management]
/// Modules: 
/// </summary>
page 5407571 "BET FN Price Mgt Loc List"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Price Management Locations';
    Editable = false;
    PageType = Worksheet;
    SourceTable = "BET FN Price Mgt Location";
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                Editable = false;
                IndentationColumn = Rec.Indentation;
                ShowAsTree = true;
                field("Line Type"; Rec."Line Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line Type.';
                    StyleExpr = Style;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    StyleExpr = Style;
                }
                field("Description"; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Name.';
                    StyleExpr = Style;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                    StyleExpr = StatusColor;
                    HideValue = HideStatus;
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Code.';
                    HideValue = HideColorCode;
                }
                field(Inventory; Rec.Inventory)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory.';
                }
                field("Transfer Inventory"; Rec."Transfer Inventory")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transfer Inventory.';
                }
                field("Current Gross Sales Price"; Rec."Current Gross Sales Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Current Gross Sales Price.';
                    BlankZero = true;
                }
                field("New Gross Sales Price"; Rec."New Gross Sales Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the New Gross Sales Price.';
                    BlankZero = true;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Notes)
            {
                ApplicationArea = All;
            }
            systempart(Control5079200; Links)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action(Complete)
            {
                ApplicationArea = All;
                Caption = 'Complete';
                Tooltip = 'Mark as Complete when relabeling is done.';
                Image = CompleteLine;

                trigger OnAction()
                var
                    BETFNPriceMgt: Codeunit "BET FN Price Mgt";
                begin
                    BETFNPriceMgt.CompleteOpenYesNo(Rec, true, false);
                    LoadPage();
                end;
            }
            action(Open)
            {
                ApplicationArea = All;
                Caption = 'Open';
                Tooltip = 'Mark as Open.';
                Image = NewStatusChange;

                trigger OnAction()
                var
                    BETFNPriceMgt: Codeunit "BET FN Price Mgt";
                begin
                    BETFNPriceMgt.CompleteOpenYesNo(Rec, false, false);
                    LoadPage();
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Complete Promoted"; Complete)
                {
                }
                actionref("Open Promoted"; Open)
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        SetStyle();
    end;

    procedure SetStyle()
    begin
        case Rec."Line Type" of
            Rec."Line Type"::Location:
                begin
                    Style := 'Strong';
                    HideColorCode := true;
                    HideStatus := true;
                end;
            Rec."Line Type"::"Price Management":
                begin
                    Style := 'Standard';
                    HideColorCode := true;
                    HideStatus := false;
                end;
            Rec."Line Type"::"Item":
                begin
                    Style := 'Standard';
                    HideColorCode := false;
                    HideStatus := false;
                end;
        end;

        case Rec.Status of
            Rec.Status::Open:
                StatusColor := 'Favorable';
            Rec.Status::Completed:
                StatusColor := 'Unfavorable';
        end;
    end;

    trigger OnOpenPage()
    begin
        LoadPage();
    end;

    local procedure LoadPage()
    var
        BETFNPriceMgtLocation: Record "BET FN Price Mgt Location";
        BETFNPriceMgtLocation2: Record "BET FN Price Mgt Location";
        BETFNPriceMgtLocation3: Record "BET FN Price Mgt Location";
        Location: Record Location;
        Item: Record Item;
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        EntryNo, EntryNoLocation : Integer;
        GettingPriceMgtLocationLbl: Label 'Getting Price Management Locations...';
    begin
        if not Rec.IsTemporary() then
            exit;

        Rec.DeleteAll();

        BETFNDialogMgt.OpenDialog(BETFNPriceMgtLocation.Count, GettingPriceMgtLocationLbl);

        EntryNo := 100;
        BETFNPriceMgtLocation.SetRange("Line Type", BETFNPriceMgtLocation."Line Type"::Location);
        if LocationFilter <> '' then
            BETFNPriceMgtLocation.SetRange("Location Code", LocationFilter);
        if BETFNPriceMgtLocation.FindSet(true, false) then
            repeat
                Rec.SetRange("Line Type", Rec."Line Type"::Location);
                Rec.SetRange("Location Code", BETFNPriceMgtLocation."Location Code");
                if Rec.IsEmpty then begin
                    BETFNDialogMgt.UpdateDialog(0);
                    Rec.Reset();
                    Rec.Init();
                    Rec := BETFNPriceMgtLocation;
                    Rec."Entry No." := EntryNoLocation;
                    if Location.Get(BETFNPriceMgtLocation."Location Code") then
                        Rec.Description := Location.Name;
                    Rec.Insert();

                    BETFNPriceMgtLocation2.SetRange("Line Type", BETFNPriceMgtLocation2."Line Type"::"Price Management");
                    BETFNPriceMgtLocation2.SetRange("Location Code", BETFNPriceMgtLocation."Location Code");
                    if Filtered then
                        BETFNPriceMgtLocation2.SetRange(Status, StatusFilter);
                    if BETFNPriceMgtLocation2.FindSet(true, false) then
                        repeat
                            Rec.Init();
                            Rec := BETFNPriceMgtLocation2;
                            Rec."Entry No." := EntryNoLocation + EntryNo;
                            Rec.Insert();

                            BETFNPriceMgtLocation3.SetRange("Line Type", BETFNPriceMgtLocation3."Line Type"::Item);
                            BETFNPriceMgtLocation3.SetRange("Document No.", BETFNPriceMgtLocation2."Document No.");
                            BETFNPriceMgtLocation3.SetRange("Location Code", BETFNPriceMgtLocation2."Location Code");
                            BETFNPriceMgtLocation3.SetRange("Colour Code", BETFNPriceMgtLocation2."Colour Code");
                            if Filtered then
                                BETFNPriceMgtLocation3.SetRange(Status, StatusFilter);
                            if BETFNPriceMgtLocation3.FindSet() then
                                repeat
                                    Rec.Init();
                                    Rec := BETFNPriceMgtLocation3;
                                    Rec."Entry No." := EntryNoLocation + EntryNo + 1;
                                    if Item.Get(BETFNPriceMgtLocation3."Item No.") then
                                        Rec.Description := Item.Description;
                                    Rec.Insert();
                                until BETFNPriceMgtLocation3.Next() = 0;
                            EntryNo += 100;
                        until BETFNPriceMgtLocation2.Next() = 0;
                    EntryNoLocation += 10000;
                end;
            until BETFNPriceMgtLocation.Next() = 0;

        BETFNDialogMgt.CloseDialog();

        Rec.Reset();
        Rec.SetCurrentKey("Entry No.");
        Rec.FindSet();
    end;

    procedure SetLocationFilter(Location: Code[10])
    begin
        LocationFilter := Location;
    end;

    procedure SetStatusFilter(Status: Enum "BET FN Price Mgt Status")
    begin
        Filtered := true;
        StatusFilter := Status;
        CurrPage.Run();
    end;

    var
        Style: Text;
        HideColorCode: Boolean;
        HideStatus: Boolean;
        StatusColor: Text;
        LocationFilter: Code[10];
        StatusFilter: Enum "BET FN Price Mgt Status";
        Filtered: Boolean;
}