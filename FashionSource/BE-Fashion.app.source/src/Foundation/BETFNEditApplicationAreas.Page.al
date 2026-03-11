/// <summary>
/// Page BET FN Edit Application Areas (ID 5232565).
/// </summary>
page 5232565 "BET FN Edit Application Areas"
{
    Caption = 'Edit Application Areas';
    PageType = Worksheet;
    SourceTable = "Application Area Setup";
    UsageCategory = None;
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Company Name"; Rec."Company Name")
                {
                    ToolTip = 'Specifies the value of the Company Name field.';
                    Editable = FieldsEditable;
                }
                field("Profile ID"; Rec."Profile ID")
                {
                    ToolTip = 'Specifies the value of the Profile ID field.';
                    Editable = FieldsEditable;
                }
                field("User ID"; Rec."User ID")
                {
                    ToolTip = 'Specifies the value of the User ID field.';
                    Editable = FieldsEditable;
                }
                field(ADCS; Rec.ADCS)
                {
                    ToolTip = 'Specifies the value of the ADCS field.';
                    Editable = FieldsEditable;
                }
                field(Advanced; Rec.Advanced)
                {
                    ToolTip = 'Specifies the value of the Advanced field.';
                    Editable = FieldsEditable;
                }
                field(Assembly; Rec."Assembly")
                {
                    ToolTip = 'Specifies the value of the Assembly field.';
                    Editable = FieldsEditable;
                }
                field(Basic; Rec.Basic)
                {
                    ToolTip = 'Specifies the value of the Basic field.';
                    Editable = FieldsEditable;
                }
                field("Basic AT"; Rec."Basic AT")
                {
                    ToolTip = 'Specifies the value of the Basic AT field.';
                    Editable = FieldsEditable;
                }
                field("Basic AU"; Rec."Basic AU")
                {
                    ToolTip = 'Specifies the value of the Basic AU field.';
                    Editable = FieldsEditable;
                }
                field("Basic BE"; Rec."Basic BE")
                {
                    ToolTip = 'Specifies the value of the Basic BE field.';
                    Editable = FieldsEditable;
                }
                field("Basic CA"; Rec."Basic CA")
                {
                    ToolTip = 'Specifies the value of the Basic CA field.';
                    Editable = FieldsEditable;
                }
                field("Basic CH"; Rec."Basic CH")
                {
                    ToolTip = 'Specifies the value of the Basic CH field.';
                    Editable = FieldsEditable;
                }
                field("Basic CZ"; Rec."Basic CZ")
                {
                    ToolTip = 'Specifies the value of the Basic CZ field.';
                    Editable = FieldsEditable;
                }
                field("Basic DE"; Rec."Basic DE")
                {
                    ToolTip = 'Specifies the value of the Basic DE field.';
                    Editable = FieldsEditable;
                }
                field("Basic DK"; Rec."Basic DK")
                {
                    ToolTip = 'Specifies the value of the Basic DK field.';
                    Editable = FieldsEditable;
                }
                field("Basic ES"; Rec."Basic ES")
                {
                    ToolTip = 'Specifies the value of the Basic ES field.';
                    Editable = FieldsEditable;
                }
                field("Basic EU"; Rec."Basic EU")
                {
                    ToolTip = 'Specifies the value of the Basic EU field.';
                    Editable = FieldsEditable;
                }
                field("Basic FI"; Rec."Basic FI")
                {
                    ToolTip = 'Specifies the value of the Basic FI field.';
                    Editable = FieldsEditable;
                }
                field("Basic FR"; Rec."Basic FR")
                {
                    ToolTip = 'Specifies the value of the Basic FR field.';
                    Editable = FieldsEditable;
                }
                field("Basic GB"; Rec."Basic GB")
                {
                    ToolTip = 'Specifies the value of the Basic GB field.';
                    Editable = FieldsEditable;
                }
                field("Basic IS"; Rec."Basic IS")
                {
                    ToolTip = 'Specifies the value of the Basic IS field.';
                    Editable = FieldsEditable;
                }
                field("Basic IT"; Rec."Basic IT")
                {
                    ToolTip = 'Specifies the value of the Basic IT field.';
                    Editable = FieldsEditable;
                }
                field("Basic MX"; Rec."Basic MX")
                {
                    ToolTip = 'Specifies the value of the Basic MX field.';
                    Editable = FieldsEditable;
                }
                field("Basic NL"; Rec."Basic NL")
                {
                    ToolTip = 'Specifies the value of the Basic NL field.';
                    Editable = FieldsEditable;
                }
                field("Basic NO"; Rec."Basic NO")
                {
                    ToolTip = 'Specifies the value of the Basic NO field.';
                    Editable = FieldsEditable;
                }
                field("Basic NZ"; Rec."Basic NZ")
                {
                    ToolTip = 'Specifies the value of the Basic NZ field.';
                    Editable = FieldsEditable;
                }
                field("Basic RU"; Rec."Basic RU")
                {
                    ToolTip = 'Specifies the value of the Basic RU field.';
                    Editable = FieldsEditable;
                }
                field("Basic SE"; Rec."Basic SE")
                {
                    ToolTip = 'Specifies the value of the Basic SE field.';
                    Editable = FieldsEditable;
                }
                field("Basic US"; Rec."Basic US")
                {
                    ToolTip = 'Specifies the value of the Basic US field.';
                    Editable = FieldsEditable;
                }
                field(BasicHR; Rec.BasicHR)
                {
                    ToolTip = 'Specifies the value of the BasicHR field.';
                    Editable = FieldsEditable;
                }
                field(Comments; Rec.Comments)
                {
                    ToolTip = 'Specifies the value of the Comments field.';
                    Editable = FieldsEditable;
                }
                field("Cost Accounting"; Rec."Cost Accounting")
                {
                    ToolTip = 'Specifies the value of the Cost Accounting field.';
                    Editable = FieldsEditable;
                }
                field(Dimensions; Rec.Dimensions)
                {
                    ToolTip = 'Specifies the value of the Dimensions field.';
                    Editable = FieldsEditable;
                }
                field("Fixed Assets"; Rec."Fixed Assets")
                {
                    ToolTip = 'Specifies the value of the Fixed Assets field.';
                    Editable = FieldsEditable;
                }
                field(Intercompany; Rec.Intercompany)
                {
                    ToolTip = 'Specifies the value of the Intercompany field.';
                    Editable = FieldsEditable;
                }
                field("Inventory Analysis"; Rec."Inventory Analysis")
                {
                    ToolTip = 'Specifies the value of the Inventory Analysis field.';
                    Editable = FieldsEditable;
                }
                field("Item Budget"; Rec."Item Budget")
                {
                    ToolTip = 'Specifies the value of the Item Budget field.';
                    Editable = FieldsEditable;
                }
                field("Item Charges"; Rec."Item Charges")
                {
                    ToolTip = 'Specifies the value of the Item Charges field.';
                    Editable = FieldsEditable;
                }
                field("Item References"; Rec."Item References")
                {
                    ToolTip = 'Specifies the value of the Item References field.';
                    Editable = FieldsEditable;
                }
                field("Item Tracking"; Rec."Item Tracking")
                {
                    ToolTip = 'Specifies the value of the Item Tracking field.';
                    Editable = FieldsEditable;
                }
                field(Jobs; Rec.Jobs)
                {
                    ToolTip = 'Specifies the value of the Jobs field.';
                    Editable = FieldsEditable;
                }
                field(Location; Rec.Location)
                {
                    ToolTip = 'Specifies the value of the Location field.';
                    Editable = FieldsEditable;
                }
                field(Manufacturing; Rec.Manufacturing)
                {
                    ToolTip = 'Specifies the value of the Manufacturing field.';
                    Editable = FieldsEditable;
                }
                field(Notes; Rec.Notes)
                {
                    ToolTip = 'Specifies the value of the Notes field.';
                    Editable = FieldsEditable;
                }
                field("Order Promising"; Rec."Order Promising")
                {
                    ToolTip = 'Specifies the value of the Order Promising field.';
                    Editable = FieldsEditable;
                }
                field(Planning; Rec.Planning)
                {
                    ToolTip = 'Specifies the value of the Planning field.';
                    Editable = FieldsEditable;
                }
                field(Prepayments; Rec.Prepayments)
                {
                    ToolTip = 'Specifies the value of the Prepayments field.';
                    Editable = FieldsEditable;
                }
                field("Purch Return Order"; Rec."Purch Return Order")
                {
                    ToolTip = 'Specifies the value of the Purch Return Order field.';
                    Editable = FieldsEditable;
                }
                field("Purchase Analysis"; Rec."Purchase Analysis")
                {
                    ToolTip = 'Specifies the value of the Purchase Analysis field.';
                    Editable = FieldsEditable;
                }
                field("Purchase Budget"; Rec."Purchase Budget")
                {
                    ToolTip = 'Specifies the value of the Purchase Budget field.';
                    Editable = FieldsEditable;
                }
                field("Record Links"; Rec."Record Links")
                {
                    ToolTip = 'Specifies the value of the Record Links field.';
                    Editable = FieldsEditable;
                }
                field("Relationship Mgmt"; Rec."Relationship Mgmt")
                {
                    ToolTip = 'Specifies the value of the Relationship Mgmt field.';
                    Editable = FieldsEditable;
                }
                field(Reservation; Rec.Reservation)
                {
                    ToolTip = 'Specifies the value of the Reservation field.';
                    Editable = FieldsEditable;
                }
                field("Sales Analysis"; Rec."Sales Analysis")
                {
                    ToolTip = 'Specifies the value of the Sales Analysis field.';
                    Editable = FieldsEditable;
                }
                field("Sales Budget"; Rec."Sales Budget")
                {
                    ToolTip = 'Specifies the value of the Sales Budget field.';
                    Editable = FieldsEditable;
                }
                field("Sales Return Order"; Rec."Sales Return Order")
                {
                    ToolTip = 'Specifies the value of the Sales Return Order field.';
                    Editable = FieldsEditable;
                }
                field("Sales Tax"; Rec."Sales Tax")
                {
                    ToolTip = 'Specifies the value of the Sales Tax field.';
                    Editable = FieldsEditable;
                }
                field(Service; Rec.Service)
                {
                    ToolTip = 'Specifies the value of the Service field.';
                    Editable = FieldsEditable;
                }
                field(Suite; Rec.Suite)
                {
                    ToolTip = 'Specifies the value of the Suite field.';
                    Editable = FieldsEditable;
                }
                field(VAT; Rec.VAT)
                {
                    ToolTip = 'Specifies the value of the VAT field.';
                    Editable = FieldsEditable;
                }
                field(Warehouse; Rec.Warehouse)
                {
                    ToolTip = 'Specifies the value of the Warehouse field.';
                    Editable = FieldsEditable;
                }
                field(SystemCreatedAt; Rec.SystemCreatedAt)
                {
                    ToolTip = 'Specifies the value of the SystemCreatedAt field.';
                    Editable = false;
                }
                field(SystemCreatedBy; FNHelperFuncs.GetUserNameFromSecurityId(Rec.SystemCreatedBy))
                {
                    Caption = 'Created by User';
                    ToolTip = 'Specifies the value of the SystemCreatedBy field.';
                    Editable = false;
                }
                field(SystemId; Rec.SystemId)
                {
                    ToolTip = 'Specifies the value of the SystemId field.';
                    Editable = false;
                }
                field(SystemModifiedAt; Rec.SystemModifiedAt)
                {
                    ToolTip = 'Specifies the value of the SystemModifiedAt field.';
                    Editable = false;
                }
                field(SystemModifiedBy; FNHelperFuncs.GetUserNameFromSecurityId(Rec.SystemModifiedBy))
                {
                    Caption = 'Modified by User';
                    ToolTip = 'Specifies the value of the SystemModifiedBy field.';
                    Editable = false;
                }
            }
        }
    }

    var
        FNHelperFuncs: Codeunit "BET FN Helpers General";
        FieldsEditable: Boolean;

    trigger OnOpenPage()
    var
        EnvironmentInformation: Codeunit "Environment Information";
        MyNotification: Notification;
        IsSaasErr: Label 'Application area editing is not allowed in SaaS-Environments.';
    begin
        if EnvironmentInformation.IsSaaS() and (not EnvironmentInformation.IsSandbox()) then begin
            MyNotification.Message := IsSaasErr;
            MyNotification.Scope := NotificationScope::LocalScope;
            MyNotification.Send();

            FieldsEditable := false;
        end else
            FieldsEditable := true;
    end;
}
