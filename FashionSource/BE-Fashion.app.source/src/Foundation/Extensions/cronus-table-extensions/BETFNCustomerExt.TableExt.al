/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407851 "BET FN Customer Ext" extends Customer
{

    // Fashion [edi], [customer-structure], WHS
    // 
    //                   Key : Head Establishment,Organization Unit No.,Customer Structure Sorting,Branch No.
    //                   Field 5407702 Customer Block Reason Description

    fields
    {
        field(5079243; "BET FN Only One Shpt Allowd"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Only One Shipment allowed';
        }
        field(5079245; "BET FN Transfer Customer"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer Customer';
            ToolTip = 'Specifies if the customer is used as a Transfer Customer.';
            trigger OnValidate()
            begin
                if CurrFieldNo = FieldNo("BET FN Transfer Customer") then
                    if not "BET FN Transfer Customer" then
                        Validate("BET FN Transfer Cust Loc Code", '');
            end;
        }
        field(5079246; "BET FN Transfer Cust Loc Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer Cust. Location Code';
            TableRelation = Location where("Use As In-Transit" = const(false));
            ToolTip = 'Specifies the Location Code of the Transfer Customer.';
            trigger OnValidate()
            var
                BETFNCustomerFunctions: Codeunit "BET FN Customer Functions";
            begin
                BETFNCustomerFunctions.UpdateConsignmentLocation_FN(Rec, CurrFieldNo);
            end;
        }
        #region [customer-structure]
        field(5079247; "BET FN Is Head Establishment"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Is Head Establishment';
            ToolTip = 'Specifies if the Customer is a Head Establishment.';
            trigger OnValidate()
            var
                BETFNCustomerFunctions: Codeunit "BET FN Customer Functions";
            begin
                BETFNCustomerFunctions.UpdateCustomerStructureOnHead_FN(Rec, xRec);
            end;
        }
        field(5079248; "BET FN Is Organization Unit"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Is Organization Unit';
            ToolTip = 'Specifies the Customer is a Organization Unit.';
            trigger OnValidate()
            var
                BETFNCustomerFunctions: Codeunit "BET FN Customer Functions";
            begin
                BETFNCustomerFunctions.UpdateCustomerStructureOnOrgUnit_FN(Rec, xRec);
            end;
        }
        field(5079249; "BET FN Is Customer"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Is Customer';
            ToolTip = 'Specifies if the record is a Customer.';
            trigger OnValidate()
            var
                CustomerStructureMgt_LC: Codeunit "BET FN Customer Structure Mgt";
            begin
                TestField("BET FN Head Establishment No");
                TestField("BET FN Organization Unit No");

                CustomerStructureMgt_LC.SetCustomerStructureSorting(Rec);
            end;
        }
        field(5079250; "BET FN Organization Unit No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Organization Unit No.';
            TableRelation = Customer."No." where("BET FN Is Organization Unit" = const(true));
            ToolTip = 'Specifies the Organization Unit No.';
            trigger OnValidate()
            var
                CustomerStructureMgt_LC: Codeunit "BET FN Customer Structure Mgt";
            begin
                CustomerStructureMgt_LC.SetDCAddress(Rec);

                // prüfen ob IsKunde gleich gesetzt werden kann
                if ("BET FN Organization Unit No" <> "No.") and
                   ("BET FN Head Establishment No" <> "No.") and
                   ("BET FN Organization Unit No" <> '') and
                   ("BET FN Head Establishment No" <> '')
                then
                    Validate("BET FN Is Customer", true);
            end;
        }
        field(5079251; "BET FN Division No"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Division No.';
            ToolTip = 'Specifies the Division No.';
        }
        field(5079252; "BET FN Customer Struc Sortg"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Structure Sorting';
            InitValue = 90;
        }
        #endregion [customer-structure]

        field(5079261; "BET FN Package List"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Package List';
            OptionCaption = ' ,Label,Document,Label and Document';
            OptionMembers = " ",Label,Document,"Label and Document";
            ToolTip = 'Specifies the Package List.';
        }
        field(5079361; "BET FN Agent No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Agent No.';
            TableRelation = "BET FN Agent";
            ToolTip = 'Specifies the Agent No.';
        }
        field(5079364; "BET FN Customer Type"; Enum "BET FN Customer Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Type';
            ToolTip = 'Specifies the Customer Type.';
        }
        field(5079365; "BET FN Business Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Business Type';
            OptionCaption = 'Whole Sale,Retail';
            OptionMembers = "Whole Sale",Retail;
            ToolTip = 'Specifies the Business Type.';
        }
        #region [customer-structure]
        field(5079366; "BET FN Head Establishment No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Head Establishment No.';
            TableRelation = Customer."No." where("BET FN Is Head Establishment" = const(true));
            ToolTip = 'Specifies the Head Establishment No.';
            trigger OnValidate()
            var
                BETFNCustomerFunctions: Codeunit "BET FN Customer Functions";
            begin
                BETFNCustomerFunctions.ValidateHeadEstablishmentNo_FN(Rec);
            end;
        }
        #endregion [customer-structure]
        field(5079367; "BET FN Branch No"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Branch No.';
            ToolTip = 'Specifies the Branch No.';
        }
        field(5079368; "BET FN Get Invoice From"; Integer)
        {

            CalcFormula = count(Customer where("Bill-to Customer No." = field("No.")));
            Caption = 'Get Invoice from';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of customers where this customer is defined as Bill-to Customer.';
        }
        field(5079369; "BET FN No Of Ship To Addresses"; Integer)
        {

            CalcFormula = count("Ship-to Address" where("Customer No." = field("No.")));
            Caption = 'Nos. Shipp-To-Addresses';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of of Ship-To-Addresses.';
        }
        field(5079370; "BET FN Def Ship To Address"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Def. Ship-To-Address';
            TableRelation = "Ship-to Address".Code where("Customer No." = field("No."));
            ToolTip = 'Specifies the default Ship-To-Address.';
            ObsoleteState = Pending;
            ObsoleteReason = '#47584: Obsolete field, replaced by MS Base App Field "Ship-to Code". Use that field instead.';
            ObsoleteTag = '27.2';
        }
        field(5079371; "BET FN Def Condition"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Def. Condition';
            TableRelation = "BET FN Supplier Condition".Code where(Type = const(Customer),
                                                             "Source No." = field("No."));
            ToolTip = 'Specifies the default Condition.';
        }
        #region [distribution]
        field(5079373; "BET FN Block Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Block Order';
            ToolTip = 'Specifies if the customer uses block orders.';
        }
        #endregion [distribution]
        field(5079374; "BET FN No Of Branches"; Integer)
        {

            CalcFormula = count(Customer where("BET FN Head Establishment No" = field("No.")));
            Caption = 'Nos.of Branches';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of Branches.';
        }
        field(5079377; "BET FN Ring"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Ring';
            TableRelation = "BET FN Ring";
            ToolTip = 'Specifies the Ring.';
        }
        field(5079378; "BET FN Customer Group"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Group';
            TableRelation = "BET FN Customer Group";
            ToolTip = 'Specifies the Customer Group.';
        }
        field(5079379; "BET FN Customer Group Desc"; Text[50])
        {

            CalcFormula = lookup("BET FN Customer Group".Description where(Code = field("BET FN Customer Group")));
            Caption = 'Customer Group Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Customer Group Description.';
        }
        field(5079380; "BET FN Payment Terms Desc"; Text[100])
        {

            CalcFormula = lookup("Payment Terms".Description where(Code = field("Payment Terms Code")));
            Caption = 'Payment Terms Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Payment Terms Description.';
        }
        field(5079381; "BET FN Payment Method Desc"; Text[100])
        {

            CalcFormula = lookup("Payment Method".Description where(Code = field("Payment Method Code")));
            Caption = 'Payment Method Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Payment Method Description.';
        }
        field(5079382; "BET FN Shipping Agent Name"; Text[50])
        {

            CalcFormula = lookup("Shipping Agent".Name where(Code = field("Shipping Agent Code")));
            Caption = 'Shipping Agent Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Shipping Agent Name.';
        }
        field(5079383; "BET FN Transfer Cust Loc Desc"; Text[100])
        {

            CalcFormula = lookup(Location.Name where(Code = field("BET FN Transfer Cust Loc Code")));
            Caption = 'Transfer Cust. Location Descr.';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Location Description of the Transfer Customer.';
        }
        field(5079384; "BET FN Shipment Method Desc"; Text[100])
        {

            CalcFormula = lookup("Shipment Method".Description where(Code = field("Shipment Method Code")));
            Caption = 'Shipment Method Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Shipment Method Description.';
        }
        field(5079385; "BET FN Sales Person Name"; Text[50])
        {

            CalcFormula = lookup("Salesperson/Purchaser".Name where(Code = field("Salesperson Code")));
            Caption = 'Sales Person Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Sales Person Name.';
        }
        field(5079460; "BET FN Per Order One Whse Shpt"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Per Order one Whs.Shipment';
            ToolTip = 'The indicator “Per Order one Whs.Shipment” can be set for the customer and will then be transferred to new sales order. In the sales order, this indicator ensures that a warehouse shipment document contains only lines from that specific sales order and not from multiple sales orders. If it is not set, a sales order may be combined with other orders from the same customer (with the same shipping address, shipment date, etc.) into a single warehouse shipment document. In the allocation process (picking proposal), this indicator can prevent (if set to YES) or allow (if set to NO) quantities from being added to an existing open warehouse shipment document for the same customer.';
        }
        #region [combine-documents]
        field(5079470; "BET FN Next Combine Doc. Date"; Date)
        {
            Caption = 'Next Combine Documents Date';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = min("BET FN Combine Documents Plan."."Next Execution Date" where("Customer No." = field("No.")));
            ToolTip = 'Specifies the next execution time for the Combine Documents function.';
        }
        #endregion [combine-documents]

        #region [customer-block]
        field(5407701; "BET FN Customer Block Rsn Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Block Reason Code';
            TableRelation = "BET FN Customer Block Reason";
            ToolTip = 'Specifies a code, that indicates if a customer is blocked for specific processes.';
        }
        field(5407702; "BET FN Customer Block Rsn Desc"; Text[50])
        {
            CalcFormula = lookup("BET FN Customer Block Reason".Description where(Code = field("BET FN Customer Block Rsn Code")));
            Caption = 'Customer Block Reason Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the description for the selected block reason code.';
        }
        #endregion [customer-block]
        #region [value-added-service]
        field(5594070; "BET FN Value Added ServGr. Cod"; Code[20])
        {
            Caption = 'Value Added Service Group Code';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Value Added Serv. Group";
            ToolTip = 'Specifies the Value Added Service Group Code.';
        }
        #endregion [value-added-service]
        #region [shadow-stock]
        field(5594090; "BET FN Shadow Loc Customer"; Boolean)
        {
            Caption = 'Shadow Location Customer';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the Shadow Location Customer.';
        }
        field(5594091; "BET FN Shadow Location Code"; Code[10])
        {
            Caption = 'Shadow Location Code';
            DataClassification = CustomerContent;
            TableRelation = Location where("BET FN Shadow Location" = const(true),
                                           "Use As In-Transit" = const(false));
            ToolTip = 'Specifies the Shadow Location Code.';
        }
        field(5594092; "BET FN Shadow Location Desc"; Text[50])
        {
            CalcFormula = lookup(Location."BET FN Description" where(Code = field("BET FN Shadow Location Code")));
            Caption = 'Shadow Location Description';
            FieldClass = FlowField;
            Editable = false;
            ToolTip = 'Specifies the Shadow Location Description.';
        }
        #endregion [shadow-stock]
        #region [adv-text]
        field(5594093; "BET FN Automatic Ext Texts"; Boolean)
        {
            Caption = 'Automatic Ext. Texts';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether extended texts should be added automatically.';
        }
        #endregion [adv-text]
    }

    keys
    {

        key("BET FN Key21"; "BET FN Head Establishment No", "BET FN Branch No")
        {
        }
        key("BET FN Key22"; "BET FN Head Establishment No", "BET FN Organization Unit No", "BET FN Customer Struc Sortg", "BET FN Branch No")
        {
        }
    }
}
