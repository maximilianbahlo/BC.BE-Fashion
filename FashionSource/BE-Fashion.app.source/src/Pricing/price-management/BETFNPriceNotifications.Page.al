/// <summary>
/// [price-management]
/// Modules:
/// </summary>
page 5407572 "BET FN Price Notifications"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Price Notifications';
    PageType = List;
    SourceTable = "BET FN Price Notif. Buffer";
    SourceTableTemporary = true;
    Extensible = true;
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;
    Permissions = tabledata "BET FN Price Mgt Header" = r,
                      tabledata "BET FN Price Notif. Buffer" = rid,
                      tabledata "Item Variant" = r;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                IndentationColumn = Rec.Indentation;
                ShowAsTree = true;
                field("Line Type"; Rec."Line Type")
                {
                    StyleExpr = Style;
                    Editable = false;
                    Visible = false;
                }
                field("No."; Rec."No.")
                {
                    StyleExpr = Style;
                    Editable = false;
                }
                field(Description; Rec.Description)
                {
                    StyleExpr = Style;
                    Editable = false;
                }
                field(Status; Rec.Status)
                {
                    StyleExpr = StatusColor;
                    HideValue = HideStatus;
                    AssistEdit = true;

                    trigger OnAssistEdit()
                    begin
                        BETFNPriceNotificationMgt.SwitchPriceNotificationStatus(Rec);
                        CurrPage.Update(false);
                    end;
                }
                field("Reduction Date"; Rec."Reduction Date")
                {
                    Editable = false;
                }
                field("Item No."; Rec."Item No.")
                {
                    StyleExpr = Style;
                    Editable = false;
                    Visible = false;
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    StyleExpr = Style;
                    Editable = false;
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    HideValue = HideColorCode;
                    Editable = false;
                }
                field(Inventory; Rec.Inventory)
                {
                    Editable = false;
                    Style = Strong;
                }
                field("Transfer Inventory"; Rec."Transfer Inventory")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Current Gross Sales Price"; Rec."Current Gross Sales Price")
                {
                    BlankZero = true;
                    Editable = false;
                    Style = Unfavorable;
                }
                field("New Gross Sales Price"; Rec."New Gross Sales Price")
                {
                    BlankZero = true;
                    Editable = false;
                    Style = Favorable;
                }
            }
        }
        area(FactBoxes)
        {
            part("BET FN Item Picture Part"; "BET FN Item Picture Part")
            {
                SubPageLink = "No." = field("Item No.");
                Visible = not UseAssignedColours;
            }
            part("BET FN Col Assi Picture Part"; "BET FN Col Assi Picture Part")
            {
                Visible = UseAssignedColours;
                SubPageLink = "Item No." = field("Item No."),
                              "Colour Code" = field("Colour Code");
            }
            systempart(Control5079201; Notes)
            {
            }
            systempart(Control5079200; Links)
            {
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(SwitchStatus)
            {
                Caption = 'Switch Status';
                ToolTip = 'Toggle the status between Open and Completed.';
                Image = Status;
                Enabled = Rec."Line Type" <> Rec."Line Type"::Location;

                trigger OnAction()
                begin
                    BETFNPriceNotificationMgt.SwitchPriceNotificationStatus(Rec);
                    CurrPage.Update(false);
                end;
            }
            action("Create New Print Job")
            {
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
                Caption = 'Create Label Print Jobs for Location';
                ToolTip = 'Creates new label print jobs for the location that lets you print price labels.';
                Image = PrintForm;

                trigger OnAction()
                begin
                    BETFNPriceNotificationMgt.CreatePrintJobsForLocation(Rec);
                end;
            }
        }
        area(Navigation)
        {
            action(Item)
            {
                Caption = 'Item';
                ToolTip = 'Show Item Card.';
                Image = Item;
                RunObject = page "Item Card";
                RunPageLink = "No." = field("Item No.");
                Enabled = Rec."Line Type" = Rec."Line Type"::Item;
            }
            action("Item Information")
            {
                Caption = 'Item Information';
                ToolTip = 'Show Item Information.';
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
                Caption = 'Price Management';
                ToolTip = 'Show Price Management.';
                Image = PriceAdjustment;
                Enabled = Rec."Line Type" <> Rec."Line Type"::Location;

                trigger OnAction()
                var
                    BETFNPostedPriceMgtHeader: Record "BET FN Posted Price Mgt Header";
                    BETFNPriceMgtHeader: Record "BET FN Price Mgt Header";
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
            actionref("SwitchStatus_Promoted"; SwitchStatus)
            {
            }
            group(Category_Process)
            {
                Caption = 'Process';
                ShowAs = SplitButton;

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

    trigger OnOpenPage()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);

        if BETFNFashionSetup."Item Picture Level" = BETFNFashionSetup."Item Picture Level"::"Assigned Colours" then
            UseAssignedColours := true
        else
            UseAssignedColours := false;

        BETFNPriceNotificationMgt.LoadPriceNotifPage(Rec, LocationFilter, Filtered, StatusFilter, ReductionDateFilter);
    end;

    local procedure SetStyle()
    begin
        case Rec."Line Type" of
            Rec."Line Type"::Location:
                begin
                    Style := Format(PageStyle::Strong);
                    HideColorCode := true;
                    HideStatus := true;
                end;
            Rec."Line Type"::"Price Management":
                begin
                    Style := Format(PageStyle::Standard);
                    HideColorCode := true;
                    HideStatus := false;
                end;
            Rec."Line Type"::Item:
                begin
                    Style := Format(PageStyle::Standard);
                    HideColorCode := false;
                    HideStatus := false;
                end;
        end;

        case Rec.Status of
            Rec.Status::Open:
                StatusColor := Format(PageStyle::Favorable);
            Rec.Status::Completed:
                StatusColor := Format(PageStyle::Unfavorable);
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

    procedure SetReductionDateFilter(NewReductionDateFilter: Text)
    begin
        ReductionDateFilter := NewReductionDateFilter;
    end;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNPriceNotificationMgt: Codeunit "BET FN Price Notification Mgt";
        Filtered: Boolean;
        HideColorCode: Boolean;
        HideStatus: Boolean;
        UseAssignedColours: Boolean;
        LocationFilter: Code[10];
        StatusFilter: Enum "BET FN Price Mgt Status";
        ReductionDateFilter: Text;
        StatusColor: Text;
        Style: Text;
}
