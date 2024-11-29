/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407849 "BET FN Contact Ext" extends Contact
{

    // beterna USC 12.07.18 Upgrade NAV 2018 CU05 - Anpassung notwendig
    // beterna CLI 05.08.19 Code-Isolierung: FN-Funktion SetNoMessage_FN gelöscht --> Funktionalität bereits durch Fkt. SetHideValidationDialog vorhanden

    fields
    {
        #region FN CRM
        field(5079203; "BET FN Salesperson"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Salesperson';
            ObsoleteState = Removed;
            ObsoleteReason = '#23342 Pending removal - field will be removed in future updates';
            ObsoleteTag = '21.1';
        }
        field(5079204; "BET FN Customer Number"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer No.';
            TableRelation = Customer;
            ToolTip = 'Specifies the customer no..';
        }
        field(5079205; "BET FN Turnover As Customer"; Decimal)
        {

            CalcFormula = sum("Value Entry"."BET FN Realized Gs Sales Amt" where("Source Type" = const(Customer),
                                                                                 "Source No." = field("BET FN Customer Number"),
                                                                                 "Posting Date" = field("Date Filter")));
            Caption = 'Turnover as Customer';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the turnover amount that has been posted on the assigned customer no..';
        }
        field(5079206; "BET FN Salutation Description"; Text[100])
        {
            CalcFormula = lookup(Salutation.Description where(Code = field("Salutation Code")));
            Caption = 'Salutation Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the salutation description.';
        }
        field(5079207; "BET FN Regular Branch"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Default Shop';
            TableRelation = Location where("BET FN Shop" = const(true));
            ToolTip = 'Specifies the default shop of that contact.';
        }
        field(5079210; "BET FN Retail Actions"; Integer)
        {
            CalcFormula = count("Segment Line" where("Contact No." = field("No.")));
            Caption = 'Retail Actions';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the no. of assigned retail actions.';
        }
        #endregion FN CRM
    }

    keys
    {
        key("BET FN Key14"; "BET FN Customer Number")
        {
        }
        key("BET FN Key15"; Name, "First Name", City, "Post Code", Address)
        {
        }
        key("BET FN Key16"; "Country/Region Code")
        {
        }
        key("BET FN Key17"; "First Name")
        {
        }

    }

}
