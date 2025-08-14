abstract class ApiConstants {
  const ApiConstants();

  ///DEVELOPMENT
  static const _baseUrl = 'https://sagetherapistbackend.onrender.com';

  ///PRODUCTION
  // static const _baseUrl = 'https://therapist.sageturtle.in/api';


  ///Auth
  static const refreshToken = '$_baseUrl/api/auth/refreshToken';
  static const therapistLogin = '$_baseUrl/api/auth/therapistlogin';
  static const therapistValidate = '$_baseUrl/api/auth/therapitvalidate';



  ///Master
  static const getAllUserTypes = '$_baseUrl/getAllUserTypes';
  static const getConcerns = '$_baseUrl//api/apihandler/concern';
  static const getExpertise = '$_baseUrl/api/apihandler/expertise';
  static const getSpecialization = '$_baseUrl/api/apihandler/specialization';
  static const getAllStates = '$_baseUrl/api/apihandler/india/state';

  ///Profile
  static const editTherapistProfile = '$_baseUrl/api/therapist/editprofile';
  static const getTherapistDetail = '$_baseUrl/api/therapist/therapistdetails';
  static const getALLTherapist = '$_baseUrl/api/therapist/alltherapists';

  /// Consultation Pricing
  static const getSessionPricing = '$_baseUrl/getSessionPricing';

  /// SessionSlots
  static const getSlots = '$_baseUrl/api/slot/week';
  static const createSlots = '$_baseUrl/api/slot/create';
  static const deleteSlots = '$_baseUrl/api/slot/delete';





  ///Appointments
  static const getupcomingappointmentsbytherapist = '$_baseUrl/api/appointment/getupcomingappointmentsbytherapist';
  static const getcompletedappointmentsbytherapist = '$_baseUrl/api/appointment/getcompletedappointmentsbytherapist';
  static const getcancelledappointmentsbytherapist = '$_baseUrl/api/appointment/getcancelledappointmentsbytherapist';


  static const getappointmentdetails = '$_baseUrl/api/appointment/getappointmentdetails';

  /// Therapist Slots.
  static const getTherapistSlots = '$_baseUrl/getTherapistSlots';
  static const getPreconsultationSlots = '$_baseUrl/getPreconsultationSlots';
  static const bookAppointmentByTherapist = '$_baseUrl/bookAppointmentByTherapist';
  static const getAllUser = '$_baseUrl/user/getAllUser';
  static const getEarningsAndCounts = '$_baseUrl/getEarningsAndCounts';

  ///clients
  static const getClientByTherapist = '$_baseUrl/api/therapist/get-client-by-therapist';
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
