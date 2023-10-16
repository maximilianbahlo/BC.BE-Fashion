/// <summary>
/// [price-management]
/// Modules: 
/// </summary>
page 5407571 "BET FN Price Notif. Worksheet"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Price Notification Worksheet';
    PageType = Worksheet;
    SourceTable = "BET FN Price Notif. Buffer";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                IndentationColumn = Rec.Indentation;
                ShowAsTree = true;
                field("Line Type"; Rec."Line Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line Type.';
                    StyleExpr = Style;
                    Editable = false;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    StyleExpr = Style;
                    Editable = false;
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. 2.';
                    StyleExpr = Style;
                    Editable = false;
                }
                field("Description"; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Name.';
                    StyleExpr = Style;
                    Editable = false;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                    StyleExpr = StatusColor;
                    HideValue = HideStatus;
                    Editable = EditStatus;

                    trigger OnValidate()
                    begin
                        CompleteOpenByStatusChange();
                    end;
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Code.';
                    HideValue = HideColorCode;
                    Editable = false;
                }
                field(Inventory; Rec.Inventory)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory.';
                    Editable = false;
                }
                field("Transfer Inventory"; Rec."Transfer Inventory")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transfer Inventory.';
                    Editable = false;
                }
                field("Reduction Date"; Rec."Reduction Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reduction Date.';
                    Editable = false;
                }
                field("Current Gross Sales Price"; Rec."Current Gross Sales Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Current Gross Sales Price.';
                    BlankZero = true;
                    Editable = false;
                }
                field("New Gross Sales Price"; Rec."New Gross Sales Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the New Gross Sales Price.';
                    BlankZero = true;
                    Editable = false;
                }
            }
        }
        area(factboxes)
        {
            part("BET FN Item Picture Part"; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("Item No.");
                Visible = not UseAssignedColours;
            }
            part("BET FN Col Assi Picture Part"; "BET FN Col Assi Picture Part")
            {
                ApplicationArea = All;
                Visible = UseAssignedColours;
                SubPageLink = "Item No." = FIELD("Item No."),
                              "Colour Code" = Field("Colour Code");
            }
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
        area(Processing)
        {
            action(Complete)
            {
                ApplicationArea = All;
                Caption = 'Set ''Completed''';
                Tooltip = 'Mark as Complete when relabeling is done.';
                Image = CompleteLine;
                Visible = Rec.Status = Rec.Status::Open;

                trigger OnAction()
                var
                    BETFNPriceMgt: Codeunit "BET FN Price Mgt";
                begin
                    BETFNPriceMgt.CompleteOpenYesNo(Rec, true);
                end;
            }
            action(Open)
            {
                ApplicationArea = All;
                Caption = 'Set ''Open''';
                Tooltip = 'Mark as Open.';
                Image = NewStatusChange;
                Visible = Rec.Status = Rec.Status::Completed;

                trigger OnAction()
                var
                    BETFNPriceMgt: Codeunit "BET FN Price Mgt";
                begin
                    BETFNPriceMgt.CompleteOpenYesNo(Rec, false);
                end;
            }
            action("Create New Print Job")
            {
                ApplicationArea = All;
                Caption = 'Create Label Print Job';
                ToolTip = 'Create a new label print job that lets you print price labels.';
                Image = PrintForm;
                Enabled = Rec."Line Type" = Rec."Line Type"::Item;

                trigger OnAction()
                var
                    BETFNLabelPrintJobMgt: Codeunit "BET FN Label Print Job Mgt";
                begin
                    BETFNLabelPrintJobMgt.CreatePrintJobFromPriceNotifications(Rec);
                end;
            }
            action("Create New Print Job All")
            {
                ApplicationArea = All;
                Caption = 'Create Label Print Jobs for Location';
                ToolTip = 'Creates new label print jobs for the location that lets you print price labels.';
                Image = PrintForm;

                trigger OnAction()
                begin
                    CreateNewPrintJobsForLoc();
                end;
            }
        }
        area(navigation)
        {
            action(Item)
            {
                ApplicationArea = All;
                Caption = 'Item';
                Tooltip = 'Show Item Card.';
                Image = Item;
                RunObject = Page "Item Card";
                RunPageLink = "No." = FIELD("Item No.");
                Enabled = Rec."Line Type" = Rec."Line Type"::Item;
            }
            action("Item Information")
            {
                ApplicationArea = All;
                Caption = 'Item Information';
                Tooltip = 'Show Item Information.';
                Image = ShowList;
                Enabled = Rec."Line Type" = Rec."Line Type"::Item;

                trigger OnAction()
                var
                    ItemVariant: Record "Item Variant";
                    BETFNMobileItemInfoMgt: Codeunit "BET FN Mobile Item Info Mgt";
                begin
                    ItemVariant.Reset();
                    ItemVariant.SetRange("Item No.", Rec."Item No.");
                    ItemVariant.FindFirst();
                    BETFNMobileItemInfoMgt.ModelInsert(ItemVariant, Rec."Location Code", '');
                end;
            }
            action("Price Management Document")
            {
                ApplicationArea = All;
                Caption = 'Price Management';
                Tooltip = 'Show Price Management.';
                Image = PriceAdjustment;
                Enabled = Rec."Line Type" <> Rec."Line Type"::Location;

                trigger OnAction()
                var
                    BETFNPriceMgtHeader: Record "BET FN Price Mgt Header";
                    BETFNPostedPriceMgtHeader: Record "BET FN Posted Price Mgt Header";
                begin
                    if BETFNPriceMgtHeader.Get(Rec."Document No.") then
                        Page.Run(Page::"BET FN Price Mgt", BETFNPriceMgtHeader)
                    else begin
                        BETFNPostedPriceMgtHeader.SetRange("Source Document No.", Rec."Document No.");
                        Page.Run(Page::"BET FN Posted Price Mgt", BETFNPostedPriceMgtHeader)
                    end;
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
                actionref("Label Print Job Promoted"; "Create New Print Job")
                {
                }
                actionref("Label Print Job All Promoted"; "Create New Print Job All")
                {
                }
            }
            group(Category_Category4)
            {
                Caption = 'Navigate';

                actionref("Item Promoted"; Item)
                {
                }
                actionref("Item Information Promoted"; "Item Information")
                {
                }
                actionref("Price Management Document Promoted"; "Price Management Document")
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
                    EditStatus := false;
                end;
            Rec."Line Type"::"Price Management":
                begin
                    Style := 'Standard';
                    HideColorCode := true;
                    HideStatus := false;
                    EditStatus := true;
                end;
            Rec."Line Type"::"Item":
                begin
                    Style := 'Standard';
                    HideColorCode := false;
                    HideStatus := false;
                    EditStatus := true;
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
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        FeatureNotAvailableMsg: Label 'This feature is not activated. Please use Price Management Locations instead.';
    begin
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        if not BETFNFashionSetup."Use Price Notif. Entry" then
            Error(FeatureNotAvailableMsg);

        if BETFNFashionSetup."Item Picture Level" = BETFNFashionSetup."Item Picture Level"::"Assigned Colours" then
            UseAssignedColours := true
        else
            UseAssignedColours := false;

        LoadPage();
    end;

    local procedure LoadPage()
    var
        BETFNPriceNotifEntry: Record "BET FN Price Notif. Entry";
        BETFNPriceNotifEntry2: Record "BET FN Price Notif. Entry";
        ItemVariab: Record Item;
        Location: Record Location;
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";
        xLocationCode: Code[10];
        xDocumentNo: Code[20];
        EntryNo: Integer;
        GettingPriceNotificationsLbl: Label 'Getting Price Notifications...';
    begin
        if not Rec.IsTemporary() then
            exit;

        Rec.DeleteAll();

        // Use default location if location filter is not set from e.g. tiles
        if LocationFilter = '' then
            LocationFilter := BETFNHelpersGeneral.GetDefaultLocation(CopyStr(UserId(), 1, 50), true);

        BETFNPriceNotifEntry.Reset();
        BETFNPriceNotifEntry.SetCurrentKey("Location Code", "Document No.", "Item No.", "Colour Code");
        BETFNPriceNotifEntry.SetRange("Location Code", LocationFilter);
        if Filtered then
            BETFNPriceNotifEntry.SetRange(Status, StatusFilter);
        OnAfterSetFilterOnBETFNPriceNotifEntry(BETFNPriceNotifEntry);

        if BETFNPriceNotifEntry.FindSet(true) then begin
            BETFNDialogMgt.OpenDialog(BETFNPriceNotifEntry.Count, GettingPriceNotificationsLbl);
            xDocumentNo := '';
            xLocationCode := '';
            EntryNo := 0;
            repeat
                BETFNDialogMgt.UpdateDialog(0);
                // For each Item from Price Notif. Entry create Location as the first level line
                if xLocationCode <> BETFNPriceNotifEntry."Location Code" then begin
                    Rec.Init();
                    Rec."Entry No." := EntryNo;
                    EntryNo += 1;
                    Rec."Location Code" := BETFNPriceNotifEntry."Location Code";
                    Rec."Item No." := BETFNPriceNotifEntry."Location Code"; // workaround to show Location Code, Price Mgt No. and Item No. in the same column
                    Rec."Line Type" := Rec."Line Type"::Location;
                    Rec.Indentation := 1;
                    Location.Get(BETFNPriceNotifEntry."Location Code");
                    Rec.Description := Location.Name;
                    Rec."Reduction Date" := BETFNPriceNotifEntry."Reduction Date";
                    OnBeforeInsertLocationLine(Rec, BETFNPriceNotifEntry);
                    Rec.Insert();
                end;

                // For each Item from Price Notif. Entry create Price Management as the second level line
                if (xDocumentNo <> BETFNPriceNotifEntry."Document No.") or (xLocationCode <> BETFNPriceNotifEntry."Location Code") then begin
                    Rec.Init();
                    Rec."Entry No." := EntryNo;
                    EntryNo += 1;
                    Rec."Line Type" := Rec."Line Type"::"Price Management";
                    Rec."Item No." := BETFNPriceNotifEntry."Document No."; // workaround to show Location Code, Price Mgt No. and Item No. in the same column
                    Rec."Location Code" := BETFNPriceNotifEntry."Location Code";
                    Rec."Document No." := BETFNPriceNotifEntry."Document No.";
                    Rec.Indentation := 2;
                    BETFNPriceNotifEntry2.Reset();
                    BETFNPriceNotifEntry2.SetRange("Document No.", BETFNPriceNotifEntry."Document No.");
                    BETFNPriceNotifEntry2.SetRange("Location Code", BETFNPriceNotifEntry."Location Code");
                    BETFNPriceNotifEntry2.SetRange(Status, BETFNPriceNotifEntry2.Status::Open);
                    BETFNPriceNotifEntry2.LockTable();
                    if BETFNPriceNotifEntry2.IsEmpty() then
                        Rec.Status := Rec.Status::Completed;
                    Rec."Reduction Date" := BETFNPriceNotifEntry."Reduction Date";
                    OnBeforeInsertPriceMgtLine(Rec, BETFNPriceNotifEntry);
                    Rec.Insert();
                end;

                // Insert each Item from Price Notif. Entry as the third level line
                Rec.Init();
                Rec."Entry No." := EntryNo;
                EntryNo += 1;
                Rec."Source Entry No." := BETFNPriceNotifEntry."Entry No.";
                Rec."Line Type" := Rec."Line Type"::Item;
                Rec.Indentation := 3;
                Rec."Document No." := BETFNPriceNotifEntry."Document No.";
                Rec."Location Code" := BETFNPriceNotifEntry."Location Code";
                Rec."Item No." := BETFNPriceNotifEntry."Item No.";
                Rec."Colour Code" := BETFNPriceNotifEntry."Colour Code";
                Rec.Inventory := BETFNPriceNotifEntry.Inventory;
                Rec."Transfer Inventory" := BETFNPriceNotifEntry."Transfer Inventory";
                Rec."Current Gross Sales Price" := BETFNPriceNotifEntry."Current Gross Sales Price";
                Rec."New Gross Sales Price" := BETFNPriceNotifEntry."New Gross Sales Price";
                Rec.Status := BETFNPriceNotifEntry.Status;
                ItemVariab.Get(BETFNPriceNotifEntry."Item No.");
                Rec.Description := ItemVariab.Description;
                Rec."Reduction Date" := BETFNPriceNotifEntry."Reduction Date";
                OnBeforeInsertItemLine(Rec, BETFNPriceNotifEntry);
                Rec.Insert();

                xDocumentNo := BETFNPriceNotifEntry."Document No.";
                xLocationCode := BETFNPriceNotifEntry."Location Code";
            until BETFNPriceNotifEntry.Next() = 0;
        end;

        BETFNDialogMgt.CloseDialog();

        Rec.Reset();
        if not Rec.IsEmpty() then // Necessary check for the tile, if the number of Open/Closed entries is 0, the page should open but show nothing
            Rec.FindSet();
    end;

    local procedure CreateNewPrintJobsForLoc()
    var
        TempBETFNPriceNotifBuffer: Record "BET FN Price Notif. Buffer" temporary;
        BETFNLabelPrintJobMgt: Codeunit "BET FN Label Print Job Mgt";
    begin
        TempBETFNPriceNotifBuffer.Reset();
        TempBETFNPriceNotifBuffer.DeleteAll();
        repeat
            if Rec."Line Type" = Rec."Line Type"::Item then begin
                TempBETFNPriceNotifBuffer.Init();
                TempBETFNPriceNotifBuffer.TransferFields(Rec);
                TempBETFNPriceNotifBuffer.Insert();
            end;
        until Rec.next() = 0;
        BETFNLabelPrintJobMgt.CreateMultiplePrintJobsFromPriceNotifications(TempBETFNPriceNotifBuffer);
    end;

    local procedure CompleteOpenByStatusChange()
    var
        BETFNPriceMgt: Codeunit "BET FN Price Mgt";
    begin
        if Rec.Status <> xRec.Status then begin
            case Rec.Status of
                Rec.Status::Completed:
                    begin

                        Rec.Status := xRec.Status;
                        BETFNPriceMgt.CompleteOpenYesNo(Rec, true);
                    end;
                Rec.Status::Open:
                    begin
                        Rec.Status := xRec.Status;
                        BETFNPriceMgt.CompleteOpenYesNo(Rec, false);
                    end;
            end;
            CurrPage.Update(false);
        end;
    end;

    procedure SetLocationFilter(Location: Code[10])
    begin
        LocationFilter := Location;
    end;

    procedure SetStatusFilter(BETFNPriceMgtStatus: Enum "BET FN Price Mgt Status")
    begin
        Filtered := true;
        StatusFilter := BETFNPriceMgtStatus;
        CurrPage.Run();
    end;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        Style: Text;
        HideColorCode: Boolean;
        HideStatus: Boolean;
        EditStatus: Boolean;
        StatusColor: Text;
        LocationFilter: Code[10];
        StatusFilter: Enum "BET FN Price Mgt Status";
        Filtered: Boolean;
        UseAssignedColours: Boolean;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSetFilterOnBETFNPriceNotifEntry(var BETFNPriceNotifEntry: Record "BET FN Price Notif. Entry")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertLocationLine(var BETFNPriceNotifBuffer: Record "BET FN Price Notif. Buffer" temporary; BETFNPriceNotifEntry: Record "BET FN Price Notif. Entry")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertPriceMgtLine(var BETFNPriceNotifBuffer: Record "BET FN Price Notif. Buffer" temporary; BETFNPriceNotifEntry: Record "BET FN Price Notif. Entry")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertItemLine(var BETFNPriceNotifBuffer: Record "BET FN Price Notif. Buffer" temporary; BETFNPriceNotifEntry: Record "BET FN Price Notif. Entry")
    begin
    end;
}