/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407866 "BET FN Location Ext" extends Location
{
    fields
    {
        field(5079240; "BET FN Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Type';
            InitValue = Retail;
            OptionCaption = 'Whole Sale,Retail';
            OptionMembers = "Whole Sale",Retail;
            ToolTip = 'Specifies whether the location is a wholesale or retail location. This classification affects pricing, availability calculations, and goods movement processes.';
            trigger OnValidate()
            var
                BETFNLocationFunctions: Codeunit "BET FN Location Functions";
            begin
                BETFNLocationFunctions.CheckTypeChangeAllowed_FN(Rec, xRec);
            end;
        }
        field(5079241; "BET FN Sequence"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Sequence';
            ToolTip = 'Determines the default order for reallocations and distributions.';
        }
        #region [store-manager]
        field(5079353; "BET FN Store Manager Sequence"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Store Manager Sequence';
            ToolTip = 'Defines the display order in the inventory matrix if this sorting was specified in the “Mobile Store Manager Setup".';
        }
        #endregion [store-manager]
        #region [nos]
        field(5079242; "BET FN Replenishment From Loc"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Replenishment from Location';
            TableRelation = Location;
            ToolTip = 'Specifies the Location Code where this location is replenished from.';
        }
        field(5079243; "BET FN Sequence For Distrn"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Sequence for replenishment';
            ToolTip = 'Specifies the sequence that determines the priority order of this location during replenishment distributions.';
        }
        #endregion [nos]
        field(5079244; "BET FN Ranking Base"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Ranking Base';
            ObsoleteState = Removed;
            ObsoleteReason = 'Removed';
            ObsoleteTag = '23.0';
        }
        field(5079245; "BET FN Ranking"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Ranking';
            ToolTip = 'Used as a weighting factor for distribution and reallocation.';
        }
        field(5079344; "BET FN Active"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Active';
            ToolTip = 'Specifies whether the location is active. Active locations are shown in the Inventory Matrix, offered in location selection filters, and can be selected or included as source/target locations in goods movement processes.';
        }
        field(5079345; "BET FN Main Warehouse"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Main Warehouse';
            ToolTip = 'Specifies whether this location acts as a central distribution hub for replenishment and reallocation processes.';
        }
        field(5079347; "BET FN Deliver With IN Transt"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Deliver with In-Transit';
            ToolTip = 'Specifies whether this warehouse should be supplied via a transit location. When enabled: creates a new location with location code + suffix # and transfer routes for this transit location.';
            trigger OnValidate()
            var
                BETFNLocationFunctions: Codeunit "BET FN Location Functions";
                IsHandled: Boolean;
            begin
                IsHandled := false;
                BETFNOnBeforeOnValidate_BETFNDeliverWithINTranst(Rec, IsHandled);
                if IsHandled then
                    exit;

                BETFNLocationFunctions.ValidateDeliverWithInTransit_FN(Rec);
            end;
        }
        field(5079348; "BET FN Shop"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Shop';
            ToolTip = 'Specifies whether the location is a retail shop. Shop locations are typically used as target locations in replenishment and distribution.';
        }
        field(5079349; "BET FN Direct Shipment"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Direct Shipment';
            ToolTip = 'Determines whether purchase orders should be delivered directly to the store location. This is a prerequisite for replenishment purchase orders with direct delivery to the store location.';
        }
        #region [nos]
        field(5079350; "BET FN Allocated Transtloc"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Allocated Transit Location';
            TableRelation = Location;
            ToolTip = 'Specifies the transit location used to calculate quantities in transit for this location (for example, in replenishment/availability calculations).';
            ObsoleteState = Pending;
            ObsoleteReason = '#49671 Pending removal - deprecated, use standard transfer routes instead (will be removed in [30.4])';
            ObsoleteTag = '28.4';
        }
        #endregion [nos]
        field(5079351; "BET FN Location Price Group"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Price Group';
            TableRelation = "Customer Price Group".Code where("BET FN Currency Code" = filter(= ''),
                                                               "Price Includes VAT" = const(true));
            ToolTip = 'Specifies the customer price group assigned to this location. Used for pricing in sales transactions associated with this location.';
        }
        field(5079352; "BET FN Posting Not Allowed"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Posting not allowed';
            ToolTip = 'Specifies whether posting is blocked for this location. When enabled, no inventory or financial entries can be posted to or from this location.';
        }
        field(5079377; "BET FN Replenished Quantity"; Decimal)
        {

            CalcFormula = sum("BET FN Replenishment Line".Quantity where("Location Code" = field(Code)));
            Caption = 'Replenished Qty.';
            DecimalPlaces = 0 : 0;
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079378; "BET FN Sales Quantity"; Decimal)
        {

            CalcFormula = - sum("Item Ledger Entry".Quantity where("Location Code" = field(Code),
                                                                   "Posting Date" = field("BET FN Date Filter"),
                                                                   "Item Category Code" = field("BET FN Item Category Filter"),
                                                                   "BET FN Colour" = field("BET FN Colour Filter"),
                                                                   "BET FN Size Run" = field("BET FN Size Run Filter"),
                                                                   "BET FN Size" = field("BET FN Size Filter"),
                                                                   "Entry Type" = const(Sale)));
            Caption = 'Sales (Quantity)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079390; "BET FN Colour Filter"; Code[35])
        {

            Caption = 'Colour Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Colour";
        }
        field(5079391; "BET FN Size Run Filter"; Code[10])
        {

            Caption = 'Size Run Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Size Runs Total";
        }
        field(5079392; "BET FN Size Filter"; Code[10])
        {

            Caption = 'Size Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Sizes Total";
        }
        field(5079394; "BET FN Date Filter"; Date)
        {

            Caption = 'Date Filter';
            FieldClass = FlowFilter;
        }
        field(5079395; "BET FN Item Category Filter"; Code[20])
        {

            Caption = 'Item Category Filter';
            FieldClass = FlowFilter;
            TableRelation = "Item Category";
        }
        field(5079396; "BET FN Chk PJ Exist Whse Rcpt"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Check Printjob Exists Whs. Rec.';
            ToolTip = 'Specifies whether the existence of a printjob is checked if a warehouse receipt is posted.';
        }
        field(5079397; "BET FN Chk PJ Exist Whse Shpt"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Check Printjob Exists Whs. Shp.';
            ToolTip = 'Specifies whether the existence of a printjob is checked if a warehouse shipment is posted.';
        }
        #region [advice]
        field(5079398; "BET FN Advice Def Target Loc"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Advice Default Target Location';
            TableRelation = Location.Code where("BET FN Advice Location" = const(false));
            ToolTip = 'Specifies the default Target Location for advices.';
            trigger OnValidate()
            var
                BETFNLocationFunctions: Codeunit "BET FN Location Functions";
            begin
                BETFNLocationFunctions.ValidateAdviceDefaultTargetLoc_FN(Rec);
            end;
        }
        field(5079399; "BET FN Advice Location QM"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Advice Location QM';
            TableRelation = Location;
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Advice Location for Quality Management.';
        }
        field(5079400; "BET FN Advice Location"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Advice Location';
            ToolTip = 'Specifies whether this location is an advice (target) location. Advice locations cannot be selected as the default advice target of another location.';
        }
        #endregion [advice]
        field(5079402; "BET FN Attached To Company"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Attached to Company';
            TableRelation = Company;
            ToolTip = 'Specifies the Company where the location is attached to.';
            trigger OnValidate()
            var
                BETFNLocationFunctions: Codeunit "BET FN Location Functions";
            begin
                BETFNLocationFunctions.ValidateAttachedCompany_FN(Rec);
            end;
        }
        field(5079403; "BET FN Shipping Agent Code"; Code[10])
        {
            DataClassification = CustomerContent;
            AccessByPermission = tabledata "Shipping Agent Services" = r;
            Caption = 'Shipping Agent Code';
            TableRelation = "Shipping Agent";
            ToolTip = 'Specifies the default shipping agent for deliveries from or to this location.';
            trigger OnValidate()
            begin
                if "BET FN Shipping Agent Code" <> xRec."BET FN Shipping Agent Code" then
                    Validate("BET FN Shipping Agt Serv Code", '');
            end;
        }
        field(5079404; "BET FN Shipping Agt Serv Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping Agent Service Code';
            TableRelation = "Shipping Agent Services".Code where("Shipping Agent Code" = field("BET FN Shipping Agent Code"));
            ToolTip = 'Specifies the default shipping agent service for deliveries from or to this location.';
        }
        field(5079405; "BET FN No Check Unit Cost Nec"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'No Check Unit Cost necessary';
            ToolTip = 'Specifies if a check of the Unit Cost is not necessary, e.g. if you want to post a positive adjustment without unit costs.';
            trigger OnValidate()
            var
                BETFNItemFunctions: Codeunit "BET FN Item Functions";
            begin
                BETFNItemFunctions.ConfirmCheckUnitCostNecessary(Database::Location, Rec."BET FN No Check Unit Cost Nec", CurrFieldNo)
            end;
        }
        field(5138632; "BET FN Global Dim 1 Code"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '1,1,1';
            Caption = 'Global Dimension 1 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            ToolTip = 'Specifies the default Global Dimension 1 value assigned to this location, used in financial entries related to it.';
            trigger OnValidate()
            var
                LocationFunctions_LC: Codeunit "BET FN Location Functions";
            begin
                LocationFunctions_LC.ValidateShortcutDimCode_FN(Rec, 1, "BET FN Global Dim 1 Code");
            end;
        }
        field(5138633; "BET FN Global Dim 2 Code"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '1,1,2';
            Caption = 'Global Dimension 2 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
            ToolTip = 'Specifies the default Global Dimension 2 value assigned to this location, used in financial entries related to it.';
            trigger OnValidate()
            var
                LocationFunctions_LC: Codeunit "BET FN Location Functions";
            begin
                LocationFunctions_LC.ValidateShortcutDimCode_FN(Rec, 2, "BET FN Global Dim 2 Code");
            end;
        }
        field(5138634; "BET FN Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
            ToolTip = 'Specifies an additional description for the location.';
        }
        field(5138635; "BET FN Allow SalesInv ItemShpt"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Allow Sales Inv. with Item Ship.';
            ToolTip = 'Allows the posting of a Correction of Values without a prior movement of items (Sales Shipment). In the background, a movement of items (Sales Shipment) will be created, which results in item ledger entries.';
        }
        field(5138636; "BET FN Allow SalesCrM ItemShpt"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Allow Sales Cr. Mem. with Item Ship.';
            ToolTip = 'Allows the posting of a Credit Memo without a prior movement of items (Return Shipment). In the background, a movement of items (Return Shipment) will be created, which results in item ledger entries.';
        }
        field(5138637; "BET FN Allow PurchInv ItemShpt"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Allow Purch Inv. with Item Ship.';
            ToolTip = 'Allows the posting of a Correction of Values without a prior movement of items (Purchase Shipment). In the background, a movement of items (Purchase Shipment) will be created, which results in item ledger entries.';
        }
        field(5138638; "BET FN Allow PurchCrM ItemShpt"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Allow Purch. Cr. Mem. with Item Ship.';
            ToolTip = 'Allows the posting of a Credit Memo without a prior movement of items (Return Receipt). In the background, a movement of items (Return Receipt) will be created, which results in item ledger entries.';
        }
        field(5232650; "BET FN Purchase Ret Bin Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Return Bin Code';
            TableRelation = Bin.Code where("Location Code" = field(Code));
            ToolTip = 'Specifies the default bin where items are placed when returned via a purchase return at this location.';
        }
        field(5232651; "BET FN Sales Return Bin Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Return Bin Code';
            TableRelation = Bin.Code where("Location Code" = field(Code));
            ToolTip = 'Specifies the default bin where items are placed when received as a sales return at this location.';
        }
        field(5232684; "BET FN Avail Loc Gr Pos Trans"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Availability Location Group Positive Transfer';
            TableRelation = "BET FN Location Group";
            ToolTip = 'Specifies the Location Group used to calculate inbound transfer quantities for availability.';
        }
        field(5232685; "BET FN Avail Loc Gr Neg Trans"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Availability Location Group Negative Transfer';
            TableRelation = "BET FN Location Group";
            ToolTip = 'Specifies the Location Group used to calculate outbound transfer quantities for availability.';
        }
        field(5232686; "BET FN Avail Loc Gr Prod Model"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Availabilty Location Group Production Model';
            TableRelation = "BET FN Location Group";
            ToolTip = 'Specifies the Location Group that is used to calculate the production output.';
        }
        field(5232687; "BET FN Avail LocGr Prod Ingred"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Availabilty Location Group Production Ingredient';
            TableRelation = "BET FN Location Group";
            ToolTip = 'Specifies the Location Group that is used to calculate the production input.';
        }
        field(5232688; "BET FN Available Loc Gr Mdl"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Availabilty Location Group Assigned Model';
            TableRelation = "BET FN Location Group";
            ToolTip = 'Specifies the Location Group that is used to calculate the assembly output.';
        }
        field(5232689; "BET FN Avail Loc Gr Ingred"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Availabilty Location Group Assigned Ingredient';
            TableRelation = "BET FN Location Group";
            ToolTip = 'Specifies the Location Group that is used to calculate the assembly input.';
        }
        field(5232690; "BET FN Available Loc Gr Purch"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Availabilty Location Group Purchase';
            TableRelation = "BET FN Location Group";
            ToolTip = 'Specifies the Location Group that is used to calculate the purchase quantities.';
        }
        field(5232691; "BET FN Available Loc Gr Sales"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Availabilty Location Group Sales';
            TableRelation = "BET FN Location Group";
            ToolTip = 'Specifies the Location Group that is used to calculate the sales quantities.';
        }
        field(5232692; "BET FN Available Loc Gr Invt"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Availabilty Location Group Inventory';
            TableRelation = "BET FN Location Group";
            ToolTip = 'Specifies the Location Group that is used to calculate the inventory.';
        }
        field(5232693; "BET FN Available Invt Zn Gr"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Availabilty Inventory Zone Group';
            TableRelation = "BET FN Zone Group";
            ToolTip = 'Specifies the Zone Group that is used to calculate the inventory.';
        }
        field(5232694; "BET FN Allocation Zone Group"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Allocation Zone Group';
            TableRelation = "BET FN Zone Group";
            ToolTip = 'Specifies the Zone Group to allocate from.';
        }
        #region FN WHS Multipicking 2 Step
        field(5232695; "BET FN 2MP Allowed"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = '2 Step Multipicking allowed';
            ObsoleteState = Removed;
            ObsoleteReason = 'Removed';
            ObsoleteTag = '23.0';
        }
        field(5232696; "BET FN 2MP Sales Ord Max Lns"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = '2 St. Multip. S. O. max. Lines';
            MinValue = 0;
            ObsoleteState = Removed;
            ObsoleteReason = 'Removed';
            ObsoleteTag = '23.0';
        }
        field(5232697; "BET FN 2MP Sales Ord Max Qty"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = '2 St. Multip. S. O. max. Qty';
            MinValue = 0;
            ObsoleteState = Removed;
            ObsoleteReason = 'Removed';
            ObsoleteTag = '23.0';
        }
        field(5232698; "BET FN 2MP Sales Ord Max SKU"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = '2 St. Multip. S. O. max. SKU Q';
            MinValue = 0;
            ObsoleteState = Removed;
            ObsoleteReason = 'Removed';
            ObsoleteTag = '23.0';
        }
        field(5232699; "BET FN 2MP Max No Of Sales Ord"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = '2 St. Multip. max. No. of S. O';
            MinValue = 0;
            ObsoleteState = Removed;
            ObsoleteReason = 'Removed';
            ObsoleteTag = '23.0';
        }
        field(5232700; "BET FN 2MP Pick From Zone"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = '2 St. Multip. Pick from Zone';
            TableRelation = Zone.Code where("Location Code" = field(Code));
            ObsoleteState = Removed;
            ObsoleteReason = 'Removed';
            ObsoleteTag = '23.0';
        }
        #endregion FN WHS Multipicking 2 Step
        field(5232701; "BET FN Trans With Inv Cr Memo"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer with Invoice/Credit Memo';
            ToolTip = 'Specifies if innercompany transfers are realized via invoices and credit memos instead of transfer orders.';
        }
        field(5232702; "BET FN Buying From Vendor No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Buy-from Vendor No.';
            TableRelation = Vendor where(Blocked = const(" "));
            ToolTip = 'Specifies the vendor used when this location acts as a receiving party in intercompany transfers via invoices.';
            trigger OnValidate()
            var
                BETFNInnercompanyPostMgt: Codeunit "BET FN Innercompany Post Mgt";
            begin
                if ("BET FN Buying From Vendor No" <> '') and ("BET FN Sell To Customer No" <> '') then
                    BETFNInnercompanyPostMgt.CheckCustomerAndVendor(Rec);
            end;
        }
        field(5232703; "BET FN Sell To Customer No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Sell-to Customer No.';
            TableRelation = Customer;
            ToolTip = 'Specifies the customer used when this location acts as a shipping party in intercompany transfers via credit memos.';
            trigger OnValidate()
            var
                BETFNInnercompanyPostMgt: Codeunit "BET FN Innercompany Post Mgt";
            begin
                if ("BET FN Buying From Vendor No" <> '') and ("BET FN Sell To Customer No" <> '') then
                    BETFNInnercompanyPostMgt.CheckCustomerAndVendor(Rec);
            end;
        }
        field(5232704; "BET FN Avail Loc Gr Sales Ord"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Availability Location Group Sales Order';
            TableRelation = "BET FN Location Group";
            ToolTip = 'Specifies the Location Group that is used to extend the locations shown in the sales matrix. Otherwise only the location of the current sales order line is shown.';
        }
        field(5232705; "BET FN Loc Gr Fltr Ut Cst Calc"; Code[10])
        {
            Caption = 'Location Group Filter Unit Cost Calculate';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Location Group";
            ToolTip = 'Specifies the location group used as a filter when calculating the unit cost for items at this location.';
        }
        field(5232706; "BET FN Area"; Code[10])
        {
            Caption = 'Area';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the area this location belongs to. Used for grouping and filtering locations.';
        }
        field(5232707; "BET FN Area Name"; Text[50])
        {
            CalcFormula = lookup(Area.Text where(Code = field("BET FN Area")));
            Caption = 'Area Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Shows the name of the area assigned to this location.';
        }
        #region [shadow-stock]
        field(5594090; "BET FN Shadow Location"; Boolean)
        {
            Caption = 'Shadow Location';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies if the Location can be attached to a Customer and used for shadow stock postings out of Sales Orders.';
        }
        #endregion [shadow-stock]
        field(5594100; "BET FN Location Group Filter"; Code[10])
        {
            Caption = 'Location Group Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Location Group";
        }
        field(5594101; "BET FN Prepay. per Whse. Shpt."; Boolean)
        {
            Caption = 'Prepayment per Warehouse Shipment';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether prepayment invoices are generated per warehouse shipment for sales orders shipped from this location. Enabling this requires warehouse shipments to be active.';
            trigger OnValidate()
            begin
                if "BET FN Prepay. per Whse. Shpt." then
                    Validate("Require Shipment", true);
            end;
        }
        field(5079200; "BET FN Location Category Code"; Code[20])
        {
            Caption = 'Location Category Code';
            TableRelation = "BET FN Location Attr Category";
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the category that the Location belongs to. Location categories also contain any assigned Location attributes.';
            trigger OnValidate()
            var
                LocationAttributeManagement: Codeunit "BET FN Loc Attr Mgt";
                LocationFunctions_LC: Codeunit "BET FN Location Functions";
            begin
                if not IsTemporary() then
                    LocationAttributeManagement.InheritAttributesFromLocationCategory(Rec, "BET FN Location Category Code", xRec."BET FN Location Category Code");
                LocationFunctions_LC.BETFNUpdateLocationCategoryId(Rec);
            end;
        }
        field(5079201; "BET FN Location Category Id"; Guid)
        {
            Caption = 'Location Category Id';
            DataClassification = SystemMetadata;
            TableRelation = "BET FN Location Attr Category".SystemId;

            trigger OnValidate()
            begin
                UpdateLocationCategoryCode();
            end;
        }
        field(5079202; "BET FN IC Drop Shipping"; Boolean)
        {
            Caption = 'IC Drop Shipping';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies that intercompany drop shipment is used with this location.';
            trigger OnValidate()
            var
                BETFNICDropShippingMgt: Codeunit "BET FN IC Drop Shipping Mgt.";
            begin
                BETFNICDropShippingMgt.CheckWarehouseSetupForLocation(Rec);
            end;
        }
        #region [Adjustment for Transfer Shipment]
        field(5079203; "BET FN Aut. Adj. Neg. Inv. Tr."; Boolean)
        {
            Caption = 'Automatic Adjustment Negative Inventory by Transfer Shipment';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether negative inventory at the location should be automatically adjusted for outbound transfers. If this is enabled, a value must be entered in the field ”BET FN Adj. Location Code“. This indicator can only be set to "Yes" if "Transit Warehouse" = NO and "BET FN Adjustment Location" = NO.';
        }
        field(5079204; "BET FN Adjustment Location"; Boolean)
        {
            Caption = 'Adjustment Location';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether the location is an adjustment location for negative inventory during transfers.';
        }
        field(5079205; "BET FN Adj. Location Code"; Code[10])
        {
            Caption = 'Adjustment Location Code';
            DataClassification = CustomerContent;
            TableRelation = Location where("BET FN Adjustment Location" = const(true));
            ToolTip = 'Specifies the code for the adjustment location. Must be filled in if "BET FN Aut. Adj. Neg. Inv. Tr." = "Yes".';
            trigger OnValidate()
            begin
                if (Rec."BET FN Adj. Location Code" <> xRec."BET FN Adj. Location Code") and (Rec."BET FN Adj. Location Code" <> '') then begin
                    Rec.TestField("Use As In-Transit", false);
                    Rec.TestField("BET FN Adjustment Location", false);
                end;
            end;
        }
        field(5079206; "BET FN Gen. Bus. PG Aut. Adj."; Code[20])
        {
            Caption = 'Gen. Business Posting Group for Adjustment Negative Inventory by Transfer Shipment';
            DataClassification = CustomerContent;
            TableRelation = "Gen. Business Posting Group";
            ToolTip = 'Specifies the Gen. Business Posting Group for Automatic Adjustment effects by Transfer Shipment with negative inventory for this location.';
        }
        #endregion [Adjustment for Transfer Shipment]

        field(5079207; "BET FN Consignment Location"; Boolean)
        {
            Caption = 'Transfer Customer Location';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies if the Location can be attached to a Customer and used for transfer postings out of Sales Orders.';
        }
    }

    keys
    {

        key("BET FN Key10"; "BET FN Ranking", "BET FN Sequence")
        {
            MaintainSiftIndex = false;
        }
        key("BET FN Key11"; "BET FN Ranking", "BET FN Sequence For Distrn")
        {
            MaintainSiftIndex = false;
        }
        key("BET FN Key12"; "BET FN Attached To Company")
        {
        }
    }
    #region [location-attributes]
    trigger OnRename()
    var
        BETFNLocationAttributeValueMapping: Record "BET FN Loc Attr Value Mapping";
    begin
        BETFNLocationAttributeValueMapping.RenameLocationAttributeValueMapping(xRec.Code, Code);
    end;

    trigger OnDelete()
    var
        BETFNLocationFunctions: Codeunit "BET FN Location Functions";
    begin
        BETFNLocationFunctions.DeleteLocationAttributeMappings_FN(Rec);
    end;
    #endregion [location-attributes]

    #region [location-attributes]
    /// <summary>
    /// BETFNUpdateLocationCategoryId.
    /// </summary>
    [Obsolete('#39948: Moved to codeunit BET FN Location Functions', '27.4')]
    procedure BETFNUpdateLocationCategoryId()
    var
        BETFNLocationAttrCategory: Record "BET FN Location Attr Category";
        GraphMgtGeneralTools: Codeunit "Graph Mgt - General Tools";
    begin
        if IsTemporary() then
            exit;

        if not GraphMgtGeneralTools.IsApiEnabled() then
            exit;

        if "BET FN Location Category Code" = '' then begin
            Clear("BET FN Location Category Id");
            exit;
        end;

#pragma warning disable LC0068
        if not BETFNLocationAttrCategory.Get("BET FN Location Category Code") then
#pragma warning restore LC0068
            exit;

        "BET FN Location Category Id" := BETFNLocationAttrCategory.SystemId;
    end;

    local procedure UpdateLocationCategoryCode()
    var
        BETFNLocationAttrCategory: Record "BET FN Location Attr Category";
    begin
        if not IsNullGuid("BET FN Location Category Id") then
            BETFNLocationAttrCategory.GetBySystemId("BET FN Location Category Id");

        "BET FN Location Category Code" := BETFNLocationAttrCategory.Code;
    end;
    #endregion [location-attributes]

    [IntegrationEvent(false, false)]
    local procedure BETFNOnBeforeOnValidate_BETFNDeliverWithINTranst(var Location: Record Location; var IsHandled: Boolean)
    begin
    end;
}
