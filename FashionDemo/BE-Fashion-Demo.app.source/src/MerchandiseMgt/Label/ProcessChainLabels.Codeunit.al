namespace BeTerna.Fashion.Demo.MerchandiseMgt;

codeunit 5399156 "Process Chain Labels"
{
    SingleInstance = true;
    Access = Internal;

    var
        // ========================================
        // PROCESS CHAIN HDR NO. SERIES
        // ========================================
        ProcessChainHdrNoTok: Label 'PROC', Locked = true, MaxLength = 10;

        // ========================================
        // PROCESS CHAIN TASK CODES
        // ========================================
        Task001Tok: Label 'TASK001', Locked = true, MaxLength = 10;
        Task002Tok: Label 'TASK002', Locked = true, MaxLength = 10;
        Task003Tok: Label 'TASK003', Locked = true, MaxLength = 10;

        // ========================================
        // PROCESS CHAIN TEMPLATE CODES
        // ========================================
        Templ001Tok: Label 'TEMPL001', Locked = true, MaxLength = 10;
        Templ002Tok: Label 'TEMPL002', Locked = true, MaxLength = 10;
        Templ003Tok: Label 'TEMPL003', Locked = true, MaxLength = 10;

        // ========================================
        // PROCESS CHAIN HDR CODES
        // ========================================
        PcHdr001Tok: Label 'PCHDR001', Locked = true, MaxLength = 10;
        PcHdr002Tok: Label 'PCHDR002', Locked = true, MaxLength = 10;
        PcHdr003Tok: Label 'PCHDR003', Locked = true, MaxLength = 10;

    // ========================================
    // GETTERS: PROCESS CHAIN HDR NO. SERIES
    // ========================================
    procedure GetProcessChainHdrNoTok(): Code[10]
    begin
        exit(ProcessChainHdrNoTok);
    end;

    // ========================================
    // GETTERS: PROCESS CHAIN TASK CODES
    // ========================================
    procedure GetTask001Tok(): Code[10]
    begin
        exit(Task001Tok);
    end;

    procedure GetTask002Tok(): Code[10]
    begin
        exit(Task002Tok);
    end;

    procedure GetTask003Tok(): Code[10]
    begin
        exit(Task003Tok);
    end;

    // ========================================
    // GETTERS: PROCESS CHAIN TEMPLATE CODES
    // ========================================
    procedure GetTempl001Tok(): Code[10]
    begin
        exit(Templ001Tok);
    end;

    procedure GetTempl002Tok(): Code[10]
    begin
        exit(Templ002Tok);
    end;

    procedure GetTempl003Tok(): Code[10]
    begin
        exit(Templ003Tok);
    end;

    // ========================================
    // GETTERS: PROCESS CHAIN HDR CODES
    // ========================================
    procedure GetPcHdr001Tok(): Code[10]
    begin
        exit(PcHdr001Tok);
    end;

    procedure GetPcHdr002Tok(): Code[10]
    begin
        exit(PcHdr002Tok);
    end;

    procedure GetPcHdr003Tok(): Code[10]
    begin
        exit(PcHdr003Tok);
    end;
}