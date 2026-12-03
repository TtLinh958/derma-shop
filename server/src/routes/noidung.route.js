import express from 'express';
import {
  layMenuVaBanner,
  layDanhSachPhacDo,
  layChiTietPhacDo,
  layCauHoiSkinQuiz,
  nopKetQuaSkinQuiz,
  layDanhSachBaiViet,
  layChiTietBaiViet,
  guiLienHe,
} from '../controllers/noidung.controller.js';

const router = express.Router();

router.get('/menu-va-banner', layMenuVaBanner);
router.get('/phac-do', layDanhSachPhacDo);
router.get('/phac-do/:slug', layChiTietPhacDo);
router.get('/skin-quiz', layCauHoiSkinQuiz);
router.post('/skin-quiz/submit', nopKetQuaSkinQuiz);
router.get('/bai-viet', layDanhSachBaiViet);
router.get('/bai-viet/:slug', layChiTietBaiViet);
router.post('/lien-he', guiLienHe);

export default router;