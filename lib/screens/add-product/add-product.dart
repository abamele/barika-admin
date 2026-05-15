import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:iconly/iconly.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uuid/uuid.dart';
//import 'package:firebase/firebase.dart' as fb;

import '../../services/global-method.dart';
import '../../services/loading-manager.dart';
import '../../services/utils.dart';
import '../../widgets/button-widget/button-widget.dart';
import '../../widgets/text-widget/text-widget.dart';

class AddProduct extends StatefulWidget {
  const AddProduct({super.key});
  static const String routeName = "\AddProduct";

  @override
  State<AddProduct> createState() => _AddProductState();
}

class _AddProductState extends State<AddProduct> {
  dynamic image;
  String? fileName;

  final _formKey = GlobalKey<FormState>();
  String _catValue = 'Beverages';
  late final TextEditingController _titleController,
      _priceController,
      _descriptionController;
  TextEditingController productOriginalPrice=TextEditingController();
  TextEditingController productDiscountPrice=TextEditingController();
  TextEditingController minOrderQty=TextEditingController();

  File? _pickedImage;
  Uint8List webImage = Uint8List(8);

  @override
  void initState() {
    productOriginalPrice = TextEditingController();
    productDiscountPrice = TextEditingController();
    _descriptionController = TextEditingController();

    super.initState();
  }

  @override
  void dispose() {
    if (mounted) {
      productOriginalPrice.dispose();
      productDiscountPrice.dispose();
      _descriptionController.dispose();
    }
    super.dispose();
  }

  bool _isLoading = false;

  // this method to upload the images ,title and price from admin app to firebase
  void _uploadForm() async {
    final isValid = _formKey.currentState!.validate();
    FocusScope.of(context).unfocus();

    if (isValid) {
      _formKey.currentState!.save();

      if (_pickedImage == null) {
        GlobalMethods.errorDialog(
            subtitle: 'Please pick up an image', context: context);
        return;
      }
      final _uuid = const Uuid().v4();
      try {
        setState(() {
          _isLoading = true;
        });

        Reference referenceRoot = FirebaseStorage.instance.ref();
        Reference referenceDirImages = referenceRoot.child("images");
        String uniqueFileName =
            DateTime.now().microsecondsSinceEpoch.toString();
        Reference referenceImageToUpload =
            referenceDirImages.child(uniqueFileName);
        await referenceImageToUpload.putData(await webImage);
        var imageUri = await referenceImageToUpload.getDownloadURL();

        //fb.StorageReference storageRef =
        //fb.storage().ref().child('images');

        //final fb.UploadTaskSnapshot uploadTaskSnapshot =
        //await storageRef.put(kIsWeb ? webImage : _pickedImage).future;
        //Uri imageUri = await uploadTaskSnapshot.ref.getDownloadURL();

        await FirebaseFirestore.instance.collection('products').doc(_uuid).set({
          'productId': _uuid,
          //'title': _titleController.text,
          'productDescription': _descriptionController.text,
          'productOriginalPrice': int.parse(productOriginalPrice.text),
          'productDiscountPrice': int.parse(productDiscountPrice.text),
          'minOderQte': int.parse(minOrderQty.text),
          'productImage': imageUri.toString(),
          'productCategory': _catValue,
          'createdAt': Timestamp.now(),
          'isOnSale': false,
          //'salePrice': 0.1,
        });
        _clearForm();
        // this method to show massage after update
        Fluttertoast.showToast(
          msg: "Product saved succefully",
          toastLength: Toast.LENGTH_LONG,
          gravity: ToastGravity.CENTER,
          timeInSecForIosWeb: 1,
        );
      } on FirebaseException catch (error) {
        GlobalMethods.errorDialog(
            subtitle: '${error.message}', context: context);
        setState(() {
          _isLoading = false;
        });
      } catch (error) {
        GlobalMethods.errorDialog(subtitle: '$error', context: context);
        setState(() {
          _isLoading = false;
        });
      } finally {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  // this method to remove the images ,title and price from firebase
  void _clearForm() {
    productOriginalPrice.clear();
    productDiscountPrice.clear();
    minOrderQty.clear();
    _descriptionController.clear();
    setState(() {
      _pickedImage = null;
      webImage = Uint8List(8);
    });
  }

  @override
  Widget build(BuildContext context) {
    final color = Utils(context).color;
    final _scaffoldColor = Theme.of(context).scaffoldBackgroundColor;
    Size size = Utils(context).getScreenSize;

    return Scaffold(
      // key
      //key: context.read<MenuController>().getAddProductscaffoldKey,
      //drawer: const SideMenu(),
      body: LoadingManager(
        isLoading: _isLoading,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /*if (Responsive.isDesktop(context))
              const Expanded(
                child: SideMenu(),
              ),*/
            Expanded(
              flex: 5,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(
                      height: 25,
                    ),
                    Padding(
                        padding: const EdgeInsets.all(8.0),
                        // header
                        child: Container(
                          alignment: Alignment.topLeft,
                          child: Text(
                            'Add Product',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 36,
                            ),
                          ),
                        )),
                    const SizedBox(
                      height: 25,
                    ),
                    Container(
                      width: size.width > 650 ? 650 : size.width,
                      color: Theme.of(context).cardColor,
                      padding: const EdgeInsets.all(16),
                      margin: const EdgeInsets.all(16),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            /*TextWidget(
                              text: 'Product title*',
                              color: color,
                              isTitle: true,
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            TextFormField(
                              controller: _titleController,
                              key: const ValueKey('Title'),
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return 'Please enter a Title';
                                }
                                return null;
                              },
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: _scaffoldColor,
                                border: InputBorder.none,
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: color,
                                    width: 1.0,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 20,
                            ),*/
                            const SizedBox(
                              height: 10,
                            ),
                            TextWidget(
                              text: 'Product Description*',
                              color: color,
                              isTitle: true,
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            TextFormField(
                              controller: _descriptionController,
                              key: const ValueKey('Description'),
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return 'Please enter a Description';
                                }
                                return null;
                              },
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: _scaffoldColor,
                                border: InputBorder.none,
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: color,
                                    width: 1.0,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 20,
                            ),
                            Row(
                              children: [
                                Expanded(
                                  flex: 2,
                                  child: FittedBox(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        TextWidget(
                                          text: 'Original Price in \$*',
                                          color: color,
                                          isTitle: true,
                                        ),
                                        const SizedBox(
                                          height: 10,
                                        ),
                                        SizedBox(
                                          width: 100,
                                          child: TextFormField(
                                            controller: productOriginalPrice,
                                            key: const ValueKey('Price \$'),
                                            keyboardType: TextInputType.number,
                                            validator: (value) {
                                              if (value!.isEmpty) {
                                                return 'Price is missed';
                                              }
                                              return null;
                                            },
                                            /*inputFormatters: <TextInputFormatter>[
                                              FilteringTextInputFormatter.allow(
                                                  RegExp(r'[0-9.]')),
                                            ],*/
                                            decoration: InputDecoration(
                                              filled: true,
                                              fillColor: _scaffoldColor,
                                              border: InputBorder.none,
                                              focusedBorder: OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: color,
                                                  width: 1.0,
                                                ),
                                              ),
                                            ),

                                          ),
                                        ),
                                        TextWidget(
                                          text: 'Discount Price in \$*',
                                          color: color,
                                          isTitle: true,
                                        ),
                                        const SizedBox(
                                          height: 10,
                                        ),
                                        SizedBox(
                                          width: 100,
                                          child: TextFormField(
                                            controller: productDiscountPrice,
                                            key: const ValueKey(
                                                'Discount Price \$'),
                                            keyboardType: TextInputType.number,
                                            validator: (value) {
                                              if (value!.isEmpty) {
                                                return 'Discount price is missed';
                                              }
                                              return null;
                                            },
                                            /*inputFormatters: <TextInputFormatter>[
                                              FilteringTextInputFormatter.allow(
                                                  RegExp(r'[0-9.]')),
                                            ],*/
                                            decoration: InputDecoration(
                                              filled: true,
                                              fillColor: _scaffoldColor,
                                              border: InputBorder.none,
                                              focusedBorder: OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: color,
                                                  width: 1.0,
                                                ),
                                              ),
                                            ),

                                          ),
                                        ),
                                        TextWidget(
                                          text: 'Minimum Order Qty*',
                                          color: color,
                                          isTitle: true,
                                        ),
                                        const SizedBox(
                                          height: 10,
                                        ),
                                        SizedBox(
                                          width: 100,
                                          child: TextFormField(
                                            controller: minOrderQty,
                                            key: const ValueKey('Order Qte'),
                                            keyboardType: TextInputType.number,
                                            validator: (value) {
                                              if (value!.isEmpty) {
                                                return 'Order quantity is missed';
                                              }
                                              return null;
                                            },
                                            /*inputFormatters: <TextInputFormatter>[
                                              FilteringTextInputFormatter.allow(
                                                  RegExp(r'[0-9.]')),
                                            ],*/
                                            decoration: InputDecoration(
                                              filled: true,
                                              fillColor: _scaffoldColor,
                                              border: InputBorder.none,
                                              focusedBorder: OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: color,
                                                  width: 1.0,
                                                ),
                                              ),
                                            ),

                                          ),
                                        ),
                                        const SizedBox(height: 20),
                                        TextWidget(
                                          text: 'Porduct category*',
                                          color: color,
                                          isTitle: true,
                                        ),
                                        const SizedBox(height: 10),
                                        // Drop down menu code here
                                        Container(
                                          color: Theme.of(context)
                                              .scaffoldBackgroundColor,
                                          child: Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: DropdownButtonHideUnderline(
                                                child: DropdownButton<String>(
                                              style: TextStyle(
                                                color: color,
                                                fontWeight: FontWeight.w600,
                                                fontSize: 18,
                                              ),
                                              value: _catValue,
                                              onChanged: (value) {
                                                setState(() {
                                                  _catValue = value!;
                                                });
                                                print(_catValue);
                                              },
                                              hint: const Text(
                                                  'Select a category'),
                                              items: const [
                                                DropdownMenuItem(
                                                  child: Text(
                                                    'Beverages',
                                                  ),
                                                  value: 'Beverages',
                                                ),
                                                DropdownMenuItem(
                                                  child: Text(
                                                    'Foodgrains',
                                                  ),
                                                  value: 'Foodgrains',
                                                ),
                                                DropdownMenuItem(
                                                  child: Text(
                                                    'Oil|Ghee|Masla',
                                                  ),
                                                  value: 'Oil|Ghee|Masla',
                                                ),
                                                DropdownMenuItem(
                                                  child: Text(
                                                    'Beauty&Hygiene',
                                                  ),
                                                  value: 'Beauty&Hygiene',
                                                ),
                                              ],
                                            )),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                // Image to be picked code is here
                                Expanded(
                                  flex: 4,
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Container(
                                        height: size.width > 650
                                            ? 350
                                            : size.width * 0.45,
                                        decoration: BoxDecoration(
                                          color: Theme.of(context)
                                              .scaffoldBackgroundColor,
                                          borderRadius:
                                              BorderRadius.circular(12.0),
                                        ),
                                        child: _pickedImage == null
                                            ? dottedBorder(color: color)
                                            : ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                                child: kIsWeb
                                                    ? Image.memory(webImage,
                                                        fit: BoxFit.fill)
                                                    : Image.file(_pickedImage!,
                                                        fit: BoxFit.fill),
                                              )),
                                  ),
                                ),
                                Expanded(
                                    flex: 1,
                                    child: FittedBox(
                                      child: Column(
                                        children: [
                                          TextButton(
                                            onPressed: () {
                                              setState(() {
                                                _pickedImage = null;
                                                webImage = Uint8List(8);
                                              });
                                            },
                                            child: TextWidget(
                                              text: 'Clear',
                                              color: Colors.red,
                                            ),
                                          ),
                                          TextButton(
                                            onPressed: () {},
                                            child: TextWidget(
                                              text: 'Update image',
                                              color: Colors.blue,
                                            ),
                                          ),
                                        ],
                                      ),
                                    )),
                              ],
                            ),
                            Padding(
                              padding: const EdgeInsets.all(18.0),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  ButtonsWidget(
                                    onPressed: _clearForm,
                                    text: 'Clear form',
                                    icon: IconlyBold.danger,
                                    backgroundColor: Colors.red.shade300,
                                  ),
                                  ButtonsWidget(
                                    onPressed: () {
                                      _uploadForm();
                                    },
                                    text: 'Save',
                                    icon: IconlyBold.upload,
                                    backgroundColor: Colors.blue,
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // this method to upload the images from device to firebase
  Future<void> _pickImage() async {
    if (!kIsWeb) {
      final ImagePicker _picker = ImagePicker();
      XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        var selected = File(image.path);
        setState(() {
          _pickedImage = selected;
        });
      } else {
        print('No image has been picked');
      }
    } else if (kIsWeb) {
      final ImagePicker _picker = ImagePicker();
      XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        var f = await image.readAsBytes();
        setState(() {
          webImage = f;
          _pickedImage = File('a');
        });
      } else {
        print('No image has been picked');
      }
    } else {
      print('Something went wrong');
    }
  }

  Widget dottedBorder({
    required Color color,
  }) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: DottedBorder(
          dashPattern: const [6.7],
          borderType: BorderType.RRect,
          color: color,
          radius: const Radius.circular(12),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(
                  Icons.image_outlined,
                  color: color,
                  size: 50,
                ),
                const SizedBox(
                  height: 20,
                ),
                TextButton(
                    onPressed: (() {
                      _pickImage();
                    }),
                    child: TextWidget(
                      text: 'Choose an image',
                      color: Colors.blue,
                    ))
              ],
            ),
          )),
    );
  }

  /*pickImage() async{
    FilePickerResult? result= await FilePicker.platform.pickFiles(
      type: FileType.image,
      allowMultiple: false
    );
    if(result != null){
      setState(() {
        image=result.files.first.bytes;
        fileName=result.files.first.name;
      });
    }
  }*/
}
