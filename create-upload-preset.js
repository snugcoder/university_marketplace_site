// https://cloudinary.com/documentation/upload_presets

require('dotenv').config();
const cloudinary = require('cloudinary').v2;

cloudinary.config({
    cloud_name: `${process.env.CLOUDINARY_CLOUD_NAME}`,
    api_key: `${process.env.CLOUDINARY_API_KEY}`,
    api_secret: `${process.env.CLOUDINARY_API_SECRET}`
});

cloudinary.api.create_upload_preset({
    name: 'marketplace-upload',
    folder: 'marketplace-images',
    allowed_formats: ['jpg', 'png'],
})
.then(uploadResult => console.log(uploadResult))
.catch(error=>console.error(error))