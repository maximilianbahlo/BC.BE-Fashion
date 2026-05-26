namespace BeTerna.Fashion.Demo.Inventory;
codeunit 5594428 "Inventory Label Tok"
{
    Access = Internal;

    var
        // ========================================
        // VAT PRODUCT POSTING GROUPS (WG100 SERIES)
        // ========================================
        VATProdPostGrpWG101Tok: Label 'WG101', Locked = true, MaxLength = 20;
        VATProdPostGrpWG102Tok: Label 'WG102', Locked = true, MaxLength = 20;
        VATProdPostGrpWG103Tok: Label 'WG103', Locked = true, MaxLength = 20;
        VATProdPostGrpWG104Tok: Label 'WG104', Locked = true, MaxLength = 20;
        VATProdPostGrpWG105Tok: Label 'WG105', Locked = true, MaxLength = 20;
        VATProdPostGrpWG106Tok: Label 'WG106', Locked = true, MaxLength = 20;
        VATProdPostGrpWG107Tok: Label 'WG107', Locked = true, MaxLength = 20;
        VATProdPostGrpWG108Tok: Label 'WG108', Locked = true, MaxLength = 20;
        VATProdPostGrpWG109Tok: Label 'WG109', Locked = true, MaxLength = 20;
        VATProdPostGrpWG110Tok: Label 'WG110', Locked = true, MaxLength = 20;
        VATProdPostGrpWG111Tok: Label 'WG111', Locked = true, MaxLength = 20;
        VATProdPostGrpWG112Tok: Label 'WG112', Locked = true, MaxLength = 20;
        VATProdPostGrpWG113Tok: Label 'WG113', Locked = true, MaxLength = 20;
        VATProdPostGrpWG114Tok: Label 'WG114', Locked = true, MaxLength = 20;
        VATProdPostGrpWG115Tok: Label 'WG115', Locked = true, MaxLength = 20;
        VATProdPostGrpWG118Tok: Label 'WG118', Locked = true, MaxLength = 20;
        VATProdPostGrpWG119Tok: Label 'WG119', Locked = true, MaxLength = 20;
        VATProdPostGrpWG122Tok: Label 'WG122', Locked = true, MaxLength = 20;
        VATProdPostGrpWG123Tok: Label 'WG123', Locked = true, MaxLength = 20;
        VATProdPostGrpWG125Tok: Label 'WG125', Locked = true, MaxLength = 20;

        // ========================================
        // VAT PRODUCT POSTING GROUPS (WG200+ SERIES)
        // ========================================
        VATProdPostGrpWG201Tok: Label 'WG201', Locked = true, MaxLength = 20;
        VATProdPostGrpWG202Tok: Label 'WG202', Locked = true, MaxLength = 20;
        VATProdPostGrpWG203Tok: Label 'WG203', Locked = true, MaxLength = 20;
        VATProdPostGrpWG204Tok: Label 'WG204', Locked = true, MaxLength = 20;
        VATProdPostGrpWG205Tok: Label 'WG205', Locked = true, MaxLength = 20;
        VATProdPostGrpWG206Tok: Label 'WG206', Locked = true, MaxLength = 20;
        VATProdPostGrpWG207Tok: Label 'WG207', Locked = true, MaxLength = 20;
        VATProdPostGrpWG208Tok: Label 'WG208', Locked = true, MaxLength = 20;
        VATProdPostGrpWG209Tok: Label 'WG209', Locked = true, MaxLength = 20;
        VATProdPostGrpWG210Tok: Label 'WG210', Locked = true, MaxLength = 20;
        VATProdPostGrpWG211Tok: Label 'WG211', Locked = true, MaxLength = 20;
        VATProdPostGrpWG212Tok: Label 'WG212', Locked = true, MaxLength = 20;
        VATProdPostGrpWG214Tok: Label 'WG214', Locked = true, MaxLength = 20;
        VATProdPostGrpWG222Tok: Label 'WG222', Locked = true, MaxLength = 20;
        VATProdPostGrpWG230Tok: Label 'WG230', Locked = true, MaxLength = 20;
        VATProdPostGrpWG290Tok: Label 'WG290', Locked = true, MaxLength = 20;


        // ========================================
        // DIVISIONS
        // ========================================
        DivisionCode1Tok: Label 'APP', Locked = true, MaxLength = 10;
        DivisionCode2Tok: Label 'SHO', Locked = true, MaxLength = 10;
        DivisionCode3Tok: Label 'ACC', Locked = true, MaxLength = 10;
        DivisionCode4Tok: Label 'HWD', Locked = true, MaxLength = 10;
        DivisionCode6Tok: Label 'ASS', Locked = true, MaxLength = 10;
        DivisionCode9Tok: Label 'ING', Locked = true, MaxLength = 10;

        // ========================================
        // ENTRY/EXIT POINTS
        // ========================================
        EntryExitPoint0001Tok: Label '0001', Locked = true, MaxLength = 10;
        EntryExitPoint0002Tok: Label '0002', Locked = true, MaxLength = 10;
        EntryExitPoint0003Tok: Label '0003', Locked = true, MaxLength = 10;
        EntryExitPoint0004Tok: Label '0004', Locked = true, MaxLength = 10;
        EntryExitPoint0005Tok: Label '0005', Locked = true, MaxLength = 10;
        EntryExitPoint0006Tok: Label '0006', Locked = true, MaxLength = 10;
        EntryExitPoint0007Tok: Label '0007', Locked = true, MaxLength = 10;
        EntryExitPoint0008Tok: Label '0008', Locked = true, MaxLength = 10;
        EntryExitPoint0009Tok: Label '0009', Locked = true, MaxLength = 10;
        EntryExitPoint0010Tok: Label '0010', Locked = true, MaxLength = 10;
        EntryExitPoint0011Tok: Label '0011', Locked = true, MaxLength = 10;
        EntryExitPoint0012Tok: Label '0012', Locked = true, MaxLength = 10;
        EntryExitPoint0013Tok: Label '0013', Locked = true, MaxLength = 10;
        EntryExitPoint0014Tok: Label '0014', Locked = true, MaxLength = 10;
        EntryExitPoint0015Tok: Label '0015', Locked = true, MaxLength = 10;
        EntryExitPoint0016Tok: Label '0016', Locked = true, MaxLength = 10;
        EntryExitPoint0017Tok: Label '0017', Locked = true, MaxLength = 10;
        EntryExitPoint0018Tok: Label '0018', Locked = true, MaxLength = 10;
        EntryExitPoint0019Tok: Label '0019', Locked = true, MaxLength = 10;
        EntryExitPoint0020Tok: Label '0020', Locked = true, MaxLength = 10;
        EntryExitPoint0021Tok: Label '0021', Locked = true, MaxLength = 10;
        EntryExitPoint0022Tok: Label '0022', Locked = true, MaxLength = 10;
        EntryExitPoint0023Tok: Label '0023', Locked = true, MaxLength = 10;
        EntryExitPoint0024Tok: Label '0024', Locked = true, MaxLength = 10;
        EntryExitPoint0025Tok: Label '0025', Locked = true, MaxLength = 10;
        EntryExitPoint0026Tok: Label '0026', Locked = true, MaxLength = 10;
        EntryExitPoint0027Tok: Label '0027', Locked = true, MaxLength = 10;
        EntryExitPoint0028Tok: Label '0028', Locked = true, MaxLength = 10;
        EntryExitPoint0029Tok: Label '0029', Locked = true, MaxLength = 10;
        EntryExitPoint0030Tok: Label '0030', Locked = true, MaxLength = 10;
        EntryExitPoint0031Tok: Label '0031', Locked = true, MaxLength = 10;
        EntryExitPoint0032Tok: Label '0032', Locked = true, MaxLength = 10;
        EntryExitPoint0033Tok: Label '0033', Locked = true, MaxLength = 10;
        EntryExitPoint0034Tok: Label '0034', Locked = true, MaxLength = 10;
        EntryExitPoint0035Tok: Label '0035', Locked = true, MaxLength = 10;
        EntryExitPoint0036Tok: Label '0036', Locked = true, MaxLength = 10;
        EntryExitPoint0037Tok: Label '0037', Locked = true, MaxLength = 10;
        EntryExitPoint0038Tok: Label '0038', Locked = true, MaxLength = 10;
        EntryExitPoint0039Tok: Label '0039', Locked = true, MaxLength = 10;
        EntryExitPoint0040Tok: Label '0040', Locked = true, MaxLength = 10;
        EntryExitPoint0041Tok: Label '0041', Locked = true, MaxLength = 10;
        EntryExitPoint0042Tok: Label '0042', Locked = true, MaxLength = 10;
        EntryExitPoint0043Tok: Label '0043', Locked = true, MaxLength = 10;
        EntryExitPoint0044Tok: Label '0044', Locked = true, MaxLength = 10;
        EntryExitPoint0045Tok: Label '0045', Locked = true, MaxLength = 10;
        EntryExitPoint0046Tok: Label '0046', Locked = true, MaxLength = 10;
        EntryExitPoint0047Tok: Label '0047', Locked = true, MaxLength = 10;
        EntryExitPoint0048Tok: Label '0048', Locked = true, MaxLength = 10;
        EntryExitPoint0049Tok: Label '0049', Locked = true, MaxLength = 10;
        EntryExitPoint0050Tok: Label '0050', Locked = true, MaxLength = 10;
        EntryExitPoint0051Tok: Label '0051', Locked = true, MaxLength = 10;
        EntryExitPoint0052Tok: Label '0052', Locked = true, MaxLength = 10;
        EntryExitPoint0053Tok: Label '0053', Locked = true, MaxLength = 10;
        EntryExitPoint0054Tok: Label '0054', Locked = true, MaxLength = 10;
        EntryExitPoint0055Tok: Label '0055', Locked = true, MaxLength = 10;
        EntryExitPoint0056Tok: Label '0056', Locked = true, MaxLength = 10;
        EntryExitPoint0057Tok: Label '0057', Locked = true, MaxLength = 10;
        EntryExitPoint0058Tok: Label '0058', Locked = true, MaxLength = 10;
        EntryExitPoint0059Tok: Label '0059', Locked = true, MaxLength = 10;
        EntryExitPoint0060Tok: Label '0060', Locked = true, MaxLength = 10;
        EntryExitPoint0061Tok: Label '0061', Locked = true, MaxLength = 10;
        EntryExitPoint0062Tok: Label '0062', Locked = true, MaxLength = 10;
        EntryExitPoint0063Tok: Label '0063', Locked = true, MaxLength = 10;
        EntryExitPoint0064Tok: Label '0064', Locked = true, MaxLength = 10;
        EntryExitPoint0065Tok: Label '0065', Locked = true, MaxLength = 10;
        EntryExitPoint0066Tok: Label '0066', Locked = true, MaxLength = 10;
        EntryExitPoint0067Tok: Label '0067', Locked = true, MaxLength = 10;
        EntryExitPoint0068Tok: Label '0068', Locked = true, MaxLength = 10;
        EntryExitPoint0069Tok: Label '0069', Locked = true, MaxLength = 10;
        EntryExitPoint0070Tok: Label '0070', Locked = true, MaxLength = 10;
        EntryExitPoint0071Tok: Label '0071', Locked = true, MaxLength = 10;
        EntryExitPoint0072Tok: Label '0072', Locked = true, MaxLength = 10;
        EntryExitPoint0073Tok: Label '0073', Locked = true, MaxLength = 10;
        EntryExitPoint0074Tok: Label '0074', Locked = true, MaxLength = 10;
        EntryExitPoint0075Tok: Label '0075', Locked = true, MaxLength = 10;
        EntryExitPoint0076Tok: Label '0076', Locked = true, MaxLength = 10;
        EntryExitPoint0077Tok: Label '0077', Locked = true, MaxLength = 10;
        EntryExitPoint0078Tok: Label '0078', Locked = true, MaxLength = 10;
        EntryExitPoint0079Tok: Label '0079', Locked = true, MaxLength = 10;
        EntryExitPoint0080Tok: Label '0080', Locked = true, MaxLength = 10;
        EntryExitPoint0081Tok: Label '0081', Locked = true, MaxLength = 10;
        EntryExitPoint0082Tok: Label '0082', Locked = true, MaxLength = 10;
        EntryExitPoint0083Tok: Label '0083', Locked = true, MaxLength = 10;
        EntryExitPoint0084Tok: Label '0084', Locked = true, MaxLength = 10;
        EntryExitPoint0085Tok: Label '0085', Locked = true, MaxLength = 10;
        EntryExitPoint0086Tok: Label '0086', Locked = true, MaxLength = 10;
        EntryExitPoint0087Tok: Label '0087', Locked = true, MaxLength = 10;
        EntryExitPoint0088Tok: Label '0088', Locked = true, MaxLength = 10;
        EntryExitPoint0089Tok: Label '0089', Locked = true, MaxLength = 10;
        EntryExitPoint0090Tok: Label '0090', Locked = true, MaxLength = 10;
        EntryExitPoint0091Tok: Label '0091', Locked = true, MaxLength = 10;
        EntryExitPoint0092Tok: Label '0092', Locked = true, MaxLength = 10;
        EntryExitPoint0093Tok: Label '0093', Locked = true, MaxLength = 10;
        EntryExitPoint0094Tok: Label '0094', Locked = true, MaxLength = 10;
        EntryExitPoint0095Tok: Label '0095', Locked = true, MaxLength = 10;
        EntryExitPoint0096Tok: Label '0096', Locked = true, MaxLength = 10;
        EntryExitPoint0097Tok: Label '0097', Locked = true, MaxLength = 10;
        EntryExitPoint0098Tok: Label '0098', Locked = true, MaxLength = 10;
        EntryExitPoint0099Tok: Label '0099', Locked = true, MaxLength = 10;
        EntryExitPoint0100Tok: Label '0100', Locked = true, MaxLength = 10;

    // ========================================
    // GETTERS: VAT PRODUCT POSTING GROUPS (WG100 SERIES)
    // ========================================
    procedure GetVATProdPostGrpWG101Tok(): Code[20]
    begin
        exit(VATProdPostGrpWG101Tok);
    end;

    procedure GetVATProdPostGrpWG102Tok(): Code[20]
    begin
        exit(VATProdPostGrpWG102Tok);
    end;

    procedure GetVATProdPostGrpWG103Tok(): Code[20]
    begin
        exit(VATProdPostGrpWG103Tok);
    end;

    procedure GetVATProdPostGrpWG104Tok(): Code[20]
    begin
        exit(VATProdPostGrpWG104Tok);
    end;

    procedure GetVATProdPostGrpWG105Tok(): Code[20]
    begin
        exit(VATProdPostGrpWG105Tok);
    end;

    procedure GetVATProdPostGrpWG106Tok(): Code[20]
    begin
        exit(VATProdPostGrpWG106Tok);
    end;

    procedure GetVATProdPostGrpWG107Tok(): Code[20]
    begin
        exit(VATProdPostGrpWG107Tok);
    end;

    procedure GetVATProdPostGrpWG108Tok(): Code[20]
    begin
        exit(VATProdPostGrpWG108Tok);
    end;

    procedure GetVATProdPostGrpWG109Tok(): Code[20]
    begin
        exit(VATProdPostGrpWG109Tok);
    end;

    procedure GetVATProdPostGrpWG110Tok(): Code[20]
    begin
        exit(VATProdPostGrpWG110Tok);
    end;

    procedure GetVATProdPostGrpWG111Tok(): Code[20]
    begin
        exit(VATProdPostGrpWG111Tok);
    end;

    procedure GetVATProdPostGrpWG112Tok(): Code[20]
    begin
        exit(VATProdPostGrpWG112Tok);
    end;

    procedure GetVATProdPostGrpWG113Tok(): Code[20]
    begin
        exit(VATProdPostGrpWG113Tok);
    end;

    procedure GetVATProdPostGrpWG114Tok(): Code[20]
    begin
        exit(VATProdPostGrpWG114Tok);
    end;

    procedure GetVATProdPostGrpWG115Tok(): Code[20]
    begin
        exit(VATProdPostGrpWG115Tok);
    end;

    procedure GetVATProdPostGrpWG118Tok(): Code[20]
    begin
        exit(VATProdPostGrpWG118Tok);
    end;

    procedure GetVATProdPostGrpWG119Tok(): Code[20]
    begin
        exit(VATProdPostGrpWG119Tok);
    end;

    procedure GetVATProdPostGrpWG122Tok(): Code[20]
    begin
        exit(VATProdPostGrpWG122Tok);
    end;

    procedure GetVATProdPostGrpWG123Tok(): Code[20]
    begin
        exit(VATProdPostGrpWG123Tok);
    end;

    procedure GetVATProdPostGrpWG125Tok(): Code[20]
    begin
        exit(VATProdPostGrpWG125Tok);
    end;

    // ========================================
    // GETTERS: VAT PRODUCT POSTING GROUPS (WG200+ SERIES)
    // ========================================
    procedure GetVATProdPostGrpWG201Tok(): Code[20]
    begin
        exit(VATProdPostGrpWG201Tok);
    end;

    procedure GetVATProdPostGrpWG202Tok(): Code[20]
    begin
        exit(VATProdPostGrpWG202Tok);
    end;

    procedure GetVATProdPostGrpWG203Tok(): Code[20]
    begin
        exit(VATProdPostGrpWG203Tok);
    end;

    procedure GetVATProdPostGrpWG204Tok(): Code[20]
    begin
        exit(VATProdPostGrpWG204Tok);
    end;

    procedure GetVATProdPostGrpWG205Tok(): Code[20]
    begin
        exit(VATProdPostGrpWG205Tok);
    end;

    procedure GetVATProdPostGrpWG206Tok(): Code[20]
    begin
        exit(VATProdPostGrpWG206Tok);
    end;

    procedure GetVATProdPostGrpWG207Tok(): Code[20]
    begin
        exit(VATProdPostGrpWG207Tok);
    end;

    procedure GetVATProdPostGrpWG208Tok(): Code[20]
    begin
        exit(VATProdPostGrpWG208Tok);
    end;

    procedure GetVATProdPostGrpWG209Tok(): Code[20]
    begin
        exit(VATProdPostGrpWG209Tok);
    end;

    procedure GetVATProdPostGrpWG210Tok(): Code[20]
    begin
        exit(VATProdPostGrpWG210Tok);
    end;

    procedure GetVATProdPostGrpWG211Tok(): Code[20]
    begin
        exit(VATProdPostGrpWG211Tok);
    end;

    procedure GetVATProdPostGrpWG212Tok(): Code[20]
    begin
        exit(VATProdPostGrpWG212Tok);
    end;

    procedure GetVATProdPostGrpWG214Tok(): Code[20]
    begin
        exit(VATProdPostGrpWG214Tok);
    end;

    procedure GetVATProdPostGrpWG222Tok(): Code[20]
    begin
        exit(VATProdPostGrpWG222Tok);
    end;

    procedure GetVATProdPostGrpWG230Tok(): Code[20]
    begin
        exit(VATProdPostGrpWG230Tok);
    end;

    procedure GetVATProdPostGrpWG290Tok(): Code[20]
    begin
        exit(VATProdPostGrpWG290Tok);
    end;

    // ========================================
    // GETTERS: DIVISIONS
    // ========================================
    procedure GetDivisionCode1Tok(): Code[10]
    begin
        exit(DivisionCode1Tok);
    end;

    procedure GetDivisionCode2Tok(): Code[10]
    begin
        exit(DivisionCode2Tok);
    end;

    procedure GetDivisionCode3Tok(): Code[10]
    begin
        exit(DivisionCode3Tok);
    end;

    procedure GetDivisionCode4Tok(): Code[10]
    begin
        exit(DivisionCode4Tok);
    end;

    procedure GetDivisionCode6Tok(): Code[10]
    begin
        exit(DivisionCode6Tok);
    end;

    procedure GetDivisionCode9Tok(): Code[10]
    begin
        exit(DivisionCode9Tok);
    end;

    // ========================================
    // GETTERS: ENTRY/EXIT POINTS
    // ========================================
    procedure GetEntryExitPoint0001Tok(): Code[10]
    begin
        exit(EntryExitPoint0001Tok);
    end;

    procedure GetEntryExitPoint0002Tok(): Code[10]
    begin
        exit(EntryExitPoint0002Tok);
    end;

    procedure GetEntryExitPoint0003Tok(): Code[10]
    begin
        exit(EntryExitPoint0003Tok);
    end;

    procedure GetEntryExitPoint0004Tok(): Code[10]
    begin
        exit(EntryExitPoint0004Tok);
    end;

    procedure GetEntryExitPoint0005Tok(): Code[10]
    begin
        exit(EntryExitPoint0005Tok);
    end;

    procedure GetEntryExitPoint0006Tok(): Code[10]
    begin
        exit(EntryExitPoint0006Tok);
    end;

    procedure GetEntryExitPoint0007Tok(): Code[10]
    begin
        exit(EntryExitPoint0007Tok);
    end;

    procedure GetEntryExitPoint0008Tok(): Code[10]
    begin
        exit(EntryExitPoint0008Tok);
    end;

    procedure GetEntryExitPoint0009Tok(): Code[10]
    begin
        exit(EntryExitPoint0009Tok);
    end;

    procedure GetEntryExitPoint0010Tok(): Code[10]
    begin
        exit(EntryExitPoint0010Tok);
    end;

    procedure GetEntryExitPoint0011Tok(): Code[10]
    begin
        exit(EntryExitPoint0011Tok);
    end;

    procedure GetEntryExitPoint0012Tok(): Code[10]
    begin
        exit(EntryExitPoint0012Tok);
    end;

    procedure GetEntryExitPoint0013Tok(): Code[10]
    begin
        exit(EntryExitPoint0013Tok);
    end;

    procedure GetEntryExitPoint0014Tok(): Code[10]
    begin
        exit(EntryExitPoint0014Tok);
    end;

    procedure GetEntryExitPoint0015Tok(): Code[10]
    begin
        exit(EntryExitPoint0015Tok);
    end;

    procedure GetEntryExitPoint0016Tok(): Code[10]
    begin
        exit(EntryExitPoint0016Tok);
    end;

    procedure GetEntryExitPoint0017Tok(): Code[10]
    begin
        exit(EntryExitPoint0017Tok);
    end;

    procedure GetEntryExitPoint0018Tok(): Code[10]
    begin
        exit(EntryExitPoint0018Tok);
    end;

    procedure GetEntryExitPoint0019Tok(): Code[10]
    begin
        exit(EntryExitPoint0019Tok);
    end;

    procedure GetEntryExitPoint0020Tok(): Code[10]
    begin
        exit(EntryExitPoint0020Tok);
    end;

    procedure GetEntryExitPoint0021Tok(): Code[10]
    begin
        exit(EntryExitPoint0021Tok);
    end;

    procedure GetEntryExitPoint0022Tok(): Code[10]
    begin
        exit(EntryExitPoint0022Tok);
    end;

    procedure GetEntryExitPoint0023Tok(): Code[10]
    begin
        exit(EntryExitPoint0023Tok);
    end;

    procedure GetEntryExitPoint0024Tok(): Code[10]
    begin
        exit(EntryExitPoint0024Tok);
    end;

    procedure GetEntryExitPoint0025Tok(): Code[10]
    begin
        exit(EntryExitPoint0025Tok);
    end;

    procedure GetEntryExitPoint0026Tok(): Code[10]
    begin
        exit(EntryExitPoint0026Tok);
    end;

    procedure GetEntryExitPoint0027Tok(): Code[10]
    begin
        exit(EntryExitPoint0027Tok);
    end;

    procedure GetEntryExitPoint0028Tok(): Code[10]
    begin
        exit(EntryExitPoint0028Tok);
    end;

    procedure GetEntryExitPoint0029Tok(): Code[10]
    begin
        exit(EntryExitPoint0029Tok);
    end;

    procedure GetEntryExitPoint0030Tok(): Code[10]
    begin
        exit(EntryExitPoint0030Tok);
    end;

    procedure GetEntryExitPoint0031Tok(): Code[10]
    begin
        exit(EntryExitPoint0031Tok);
    end;

    procedure GetEntryExitPoint0032Tok(): Code[10]
    begin
        exit(EntryExitPoint0032Tok);
    end;

    procedure GetEntryExitPoint0033Tok(): Code[10]
    begin
        exit(EntryExitPoint0033Tok);
    end;

    procedure GetEntryExitPoint0034Tok(): Code[10]
    begin
        exit(EntryExitPoint0034Tok);
    end;

    procedure GetEntryExitPoint0035Tok(): Code[10]
    begin
        exit(EntryExitPoint0035Tok);
    end;

    procedure GetEntryExitPoint0036Tok(): Code[10]
    begin
        exit(EntryExitPoint0036Tok);
    end;

    procedure GetEntryExitPoint0037Tok(): Code[10]
    begin
        exit(EntryExitPoint0037Tok);
    end;

    procedure GetEntryExitPoint0038Tok(): Code[10]
    begin
        exit(EntryExitPoint0038Tok);
    end;

    procedure GetEntryExitPoint0039Tok(): Code[10]
    begin
        exit(EntryExitPoint0039Tok);
    end;

    procedure GetEntryExitPoint0040Tok(): Code[10]
    begin
        exit(EntryExitPoint0040Tok);
    end;

    procedure GetEntryExitPoint0041Tok(): Code[10]
    begin
        exit(EntryExitPoint0041Tok);
    end;

    procedure GetEntryExitPoint0042Tok(): Code[10]
    begin
        exit(EntryExitPoint0042Tok);
    end;

    procedure GetEntryExitPoint0043Tok(): Code[10]
    begin
        exit(EntryExitPoint0043Tok);
    end;

    procedure GetEntryExitPoint0044Tok(): Code[10]
    begin
        exit(EntryExitPoint0044Tok);
    end;

    procedure GetEntryExitPoint0045Tok(): Code[10]
    begin
        exit(EntryExitPoint0045Tok);
    end;

    procedure GetEntryExitPoint0046Tok(): Code[10]
    begin
        exit(EntryExitPoint0046Tok);
    end;

    procedure GetEntryExitPoint0047Tok(): Code[10]
    begin
        exit(EntryExitPoint0047Tok);
    end;

    procedure GetEntryExitPoint0048Tok(): Code[10]
    begin
        exit(EntryExitPoint0048Tok);
    end;

    procedure GetEntryExitPoint0049Tok(): Code[10]
    begin
        exit(EntryExitPoint0049Tok);
    end;

    procedure GetEntryExitPoint0050Tok(): Code[10]
    begin
        exit(EntryExitPoint0050Tok);
    end;

    procedure GetEntryExitPoint0051Tok(): Code[10]
    begin
        exit(EntryExitPoint0051Tok);
    end;

    procedure GetEntryExitPoint0052Tok(): Code[10]
    begin
        exit(EntryExitPoint0052Tok);
    end;

    procedure GetEntryExitPoint0053Tok(): Code[10]
    begin
        exit(EntryExitPoint0053Tok);
    end;

    procedure GetEntryExitPoint0054Tok(): Code[10]
    begin
        exit(EntryExitPoint0054Tok);
    end;

    procedure GetEntryExitPoint0055Tok(): Code[10]
    begin
        exit(EntryExitPoint0055Tok);
    end;

    procedure GetEntryExitPoint0056Tok(): Code[10]
    begin
        exit(EntryExitPoint0056Tok);
    end;

    procedure GetEntryExitPoint0057Tok(): Code[10]
    begin
        exit(EntryExitPoint0057Tok);
    end;

    procedure GetEntryExitPoint0058Tok(): Code[10]
    begin
        exit(EntryExitPoint0058Tok);
    end;

    procedure GetEntryExitPoint0059Tok(): Code[10]
    begin
        exit(EntryExitPoint0059Tok);
    end;

    procedure GetEntryExitPoint0060Tok(): Code[10]
    begin
        exit(EntryExitPoint0060Tok);
    end;

    procedure GetEntryExitPoint0061Tok(): Code[10]
    begin
        exit(EntryExitPoint0061Tok);
    end;

    procedure GetEntryExitPoint0062Tok(): Code[10]
    begin
        exit(EntryExitPoint0062Tok);
    end;

    procedure GetEntryExitPoint0063Tok(): Code[10]
    begin
        exit(EntryExitPoint0063Tok);
    end;

    procedure GetEntryExitPoint0064Tok(): Code[10]
    begin
        exit(EntryExitPoint0064Tok);
    end;

    procedure GetEntryExitPoint0065Tok(): Code[10]
    begin
        exit(EntryExitPoint0065Tok);
    end;

    procedure GetEntryExitPoint0066Tok(): Code[10]
    begin
        exit(EntryExitPoint0066Tok);
    end;

    procedure GetEntryExitPoint0067Tok(): Code[10]
    begin
        exit(EntryExitPoint0067Tok);
    end;

    procedure GetEntryExitPoint0068Tok(): Code[10]
    begin
        exit(EntryExitPoint0068Tok);
    end;

    procedure GetEntryExitPoint0069Tok(): Code[10]
    begin
        exit(EntryExitPoint0069Tok);
    end;

    procedure GetEntryExitPoint0070Tok(): Code[10]
    begin
        exit(EntryExitPoint0070Tok);
    end;

    procedure GetEntryExitPoint0071Tok(): Code[10]
    begin
        exit(EntryExitPoint0071Tok);
    end;

    procedure GetEntryExitPoint0072Tok(): Code[10]
    begin
        exit(EntryExitPoint0072Tok);
    end;

    procedure GetEntryExitPoint0073Tok(): Code[10]
    begin
        exit(EntryExitPoint0073Tok);
    end;

    procedure GetEntryExitPoint0074Tok(): Code[10]
    begin
        exit(EntryExitPoint0074Tok);
    end;

    procedure GetEntryExitPoint0075Tok(): Code[10]
    begin
        exit(EntryExitPoint0075Tok);
    end;

    procedure GetEntryExitPoint0076Tok(): Code[10]
    begin
        exit(EntryExitPoint0076Tok);
    end;

    procedure GetEntryExitPoint0077Tok(): Code[10]
    begin
        exit(EntryExitPoint0077Tok);
    end;

    procedure GetEntryExitPoint0078Tok(): Code[10]
    begin
        exit(EntryExitPoint0078Tok);
    end;

    procedure GetEntryExitPoint0079Tok(): Code[10]
    begin
        exit(EntryExitPoint0079Tok);
    end;

    procedure GetEntryExitPoint0080Tok(): Code[10]
    begin
        exit(EntryExitPoint0080Tok);
    end;

    procedure GetEntryExitPoint0081Tok(): Code[10]
    begin
        exit(EntryExitPoint0081Tok);
    end;

    procedure GetEntryExitPoint0082Tok(): Code[10]
    begin
        exit(EntryExitPoint0082Tok);
    end;

    procedure GetEntryExitPoint0083Tok(): Code[10]
    begin
        exit(EntryExitPoint0083Tok);
    end;

    procedure GetEntryExitPoint0084Tok(): Code[10]
    begin
        exit(EntryExitPoint0084Tok);
    end;

    procedure GetEntryExitPoint0085Tok(): Code[10]
    begin
        exit(EntryExitPoint0085Tok);
    end;

    procedure GetEntryExitPoint0086Tok(): Code[10]
    begin
        exit(EntryExitPoint0086Tok);
    end;

    procedure GetEntryExitPoint0087Tok(): Code[10]
    begin
        exit(EntryExitPoint0087Tok);
    end;

    procedure GetEntryExitPoint0088Tok(): Code[10]
    begin
        exit(EntryExitPoint0088Tok);
    end;

    procedure GetEntryExitPoint0089Tok(): Code[10]
    begin
        exit(EntryExitPoint0089Tok);
    end;

    procedure GetEntryExitPoint0090Tok(): Code[10]
    begin
        exit(EntryExitPoint0090Tok);
    end;

    procedure GetEntryExitPoint0091Tok(): Code[10]
    begin
        exit(EntryExitPoint0091Tok);
    end;

    procedure GetEntryExitPoint0092Tok(): Code[10]
    begin
        exit(EntryExitPoint0092Tok);
    end;

    procedure GetEntryExitPoint0093Tok(): Code[10]
    begin
        exit(EntryExitPoint0093Tok);
    end;

    procedure GetEntryExitPoint0094Tok(): Code[10]
    begin
        exit(EntryExitPoint0094Tok);
    end;

    procedure GetEntryExitPoint0095Tok(): Code[10]
    begin
        exit(EntryExitPoint0095Tok);
    end;

    procedure GetEntryExitPoint0096Tok(): Code[10]
    begin
        exit(EntryExitPoint0096Tok);
    end;

    procedure GetEntryExitPoint0097Tok(): Code[10]
    begin
        exit(EntryExitPoint0097Tok);
    end;

    procedure GetEntryExitPoint0098Tok(): Code[10]
    begin
        exit(EntryExitPoint0098Tok);
    end;

    procedure GetEntryExitPoint0099Tok(): Code[10]
    begin
        exit(EntryExitPoint0099Tok);
    end;

    procedure GetEntryExitPoint0100Tok(): Code[10]
    begin
        exit(EntryExitPoint0100Tok);
    end;
}
