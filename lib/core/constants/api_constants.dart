abstract class ApiConstants {
  const ApiConstants();

  ///DEVELOPMENT
  // static const _baseUrl = 'https://therapist-backend-wi5g.onrender.com/api';

  ///PRODUCTION
  static const _baseUrl = 'https://therapist.sageturtle.in/api';


  ///Auth
  static const refreshToken = '$_baseUrl/auth/refreshToken';

  static const userAuthForMobile = '$_baseUrl/auth/userAuthForMobile';
  static const sendOtpWithEmail = '$_baseUrl/auth/sendOtpWithEmail';
  static const sendOtpWithSms = '$_baseUrl/auth/sendOtpWithSms';
  static const validateOTP = '$_baseUrl/auth/validateOTP';

  ///Master
  static const getAllUserTypes = '$_baseUrl/getAllUserTypes';
  static const getConcernByRole = '$_baseUrl/getConcernByRole';
  static const getAllExpertise = '$_baseUrl/getAllExpertise';
  static const getAllSpecialization = '$_baseUrl/getAllSpecialization';
  static const getStateList = '$_baseUrl/getStateList';

  ///Profile
  static const updateTherapistDetail = '$_baseUrl/updateTherapistDetail';
  static const getTherapistDetail = '$_baseUrl/therapistDetail';

  /// Consultation Pricing
  static const getSessionPricing = '$_baseUrl/getSessionPricing';

  /// SessionSlots
  static const getSessionSlots = '$_baseUrl/getTherapistSessionSlots';
  static const getInPersonSlotsByTherapist = '$_baseUrl/getInPersonSlotsByTherapist';
  static const getPreConsultationSlotsByTherapist = '$_baseUrl/getPreconsultationSlotsByTherapist';

  static const generateSessionSlots = '$_baseUrl/generateTherapistSlots';
  static const generateTherapistInPersonSlots = '$_baseUrl/generateTherapistInPersonSlots';
  static const generateTherapistPreConsultationSlots = '$_baseUrl/generateTherapistPreconsultationSlots';

  static const deleteSessionSlots = '$_baseUrl/deleteTherapistSlot';
  static const deleteInPersonSessionSlots = '$_baseUrl/deleteTherapistInPersonSlot';
  static const deletePreConsultationSessionSlots = '$_baseUrl/deleteTherapistPreconsultationSlots';

  ///Appointments
  static const getTherapistAppointmentsByStatus = '$_baseUrl/getTherapistAppointmentsByStatus';
  static const getAppointmentDetail = '$_baseUrl/getAppointmentDetail';

  /// Therapist Slots.
  static const getTherapistSlots = '$_baseUrl/getTherapistSlots';
  static const getPreconsultationSlots = '$_baseUrl/getPreconsultationSlots';
  static const bookAppointmentByTherapist = '$_baseUrl/bookAppointmentByTherapist';
  static const getAllUser = '$_baseUrl/user/getAllUser';
  static const getEarningsAndCounts = '$_baseUrl/getEarningsAndCounts';

  ///clients
  static const getAllUsersByTherapist = '$_baseUrl/getAllUsersByTherapist';
  static const getGivenSessionReferralList = '$_baseUrl/getGivenSessionReferralList';
  static const getClientBookingHistory = '$_baseUrl/getClientBookingHistory';
  static const getAllSessionNotesByUserId = '$_baseUrl/getAllSessionNotesByUserId';
  static const getAllSessionNotesByAppointmentId = '$_baseUrl/getAllSessionNotesByAppointmentId';
  static const getClientHistory = '$_baseUrl/getClientHistory';
  static const getUserDetails = '$_baseUrl/getUserDetails';

  ///Insights
  static const getAllAppointmentDataPerMonth = '$_baseUrl/getAllAppointmentDataPerMonth';
  static const getAllLiveChatDataPerMonth = '$_baseUrl/getAllLiveChatDataPerMonth';
  static const getTransactionHistoryForTherapist = '$_baseUrl/getTransactionHistoryForTherapist';

  /// Live Chat
  static const startChat = '$_baseUrl/startChat';
  static const endChat = '$_baseUrl/endChat';
  static const toggleLiveStatus = '$_baseUrl/toggleLiveStatus';



}
