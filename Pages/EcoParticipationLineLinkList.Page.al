page 50232 "EcoParticipation LineLink List"
{
    Caption = 'Eco-participation line links', Comment = 'FRA="Liens lignes éco-participation"';
    PageType = List;
    SourceTable = "EcoParticipation Line Link";
    ApplicationArea = All;
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Document Type"; Rec."Document Type")
                {
                    ApplicationArea = All;
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                }
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    ApplicationArea = All;
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                }
                field("EcoParticipation Code"; Rec."EcoParticipation Code")
                {
                    ApplicationArea = All;
                }
                field(Coefficient; Rec.Coefficient)
                {
                    ApplicationArea = All;
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    ApplicationArea = All;
                }
                field("Amount Excl. VAT"; Rec."Amount Excl. VAT")
                {
                    ApplicationArea = All;
                }
                field("Product Posting Group Code"; Rec."Product Posting Group Code")
                {
                    ApplicationArea = All;
                }
                field(Blocked; Rec.Blocked)
                {
                    ApplicationArea = All;
                }
                field("VAT Prod. Posting Group"; Rec."VAT Prod. Posting Group")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(ViewCard)
            {
                Caption = 'Edit Line', Comment = 'FRA="Modifier ligne"';
                ApplicationArea = All;
                Image = EditLines;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = page "EcoParticipation LineLink Card";
                RunPageMode = Edit;
            }
        }
    }
}
