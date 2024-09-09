const crypto = require('crypto');
const QRCode = require('qrcode');
const path = require('path');

export async function generate_qr(id, username){
    try{
        // Compute simple hash of user
        const hash = crypto.createHash('sha256').update(id + username).digest('hex');
        const file_name = `${hash}.png`
        const temp_file = path.join(__dirname, file_name);

        // Generate QR code
        await QRCode.toFile(temp_file, hash);

        return { file_name, temp_file, hash };
    } catch (err) {
      console.error('Error generating QR code:', err);
      throw new Error(err.message);
    }
}