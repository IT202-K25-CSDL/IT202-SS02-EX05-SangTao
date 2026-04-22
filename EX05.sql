USE shop_db;

DROP TABLE IF EXISTS TRANSACTIONS;
DROP TABLE IF EXISTS WALLETS;

CREATE TABLE WALLETS (
    WalletID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT UNIQUE NOT NULL,          
    Balance DECIMAL(19, 4) DEFAULT 0,        
    
    CONSTRAINT chk_balance_not_negative CHECK (Balance >= 0)
);

CREATE TABLE TRANSACTIONS (
    TransactionID INT PRIMARY KEY AUTO_INCREMENT,
    WalletID INT NOT NULL,                  
    Amount DECIMAL(19, 4) NOT NULL,          
    TransactionType VARCHAR(20),            
    Time DATETIME DEFAULT CURRENT_TIMESTAMP, 
    
    CONSTRAINT fk_wallet_id FOREIGN KEY (WalletID) REFERENCES WALLETS(WalletID),
    
    CONSTRAINT chk_amount_positive CHECK (Amount > 0)
);
describe wallets;
describe transactions;
