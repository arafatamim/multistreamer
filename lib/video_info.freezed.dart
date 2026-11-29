// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'video_info.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$VideoThumbnail {

 String get url; num? get width; num? get height; String? get resolution;
/// Create a copy of VideoThumbnail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VideoThumbnailCopyWith<VideoThumbnail> get copyWith => _$VideoThumbnailCopyWithImpl<VideoThumbnail>(this as VideoThumbnail, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as VideoThumbnail;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VideoThumbnail&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.width, _this.width) || other.width == _this.width)&&(identical(other.height, _this.height) || other.height == _this.height)&&(identical(other.resolution, _this.resolution) || other.resolution == _this.resolution));
}


@override
int get hashCode {
  final _this = this as VideoThumbnail;
  return Object.hash(runtimeType,_this.url,_this.width,_this.height,_this.resolution);
}

@override
String toString() {
  final _this = this as VideoThumbnail;
  return 'VideoThumbnail(url: ${_this.url}, width: ${_this.width}, height: ${_this.height}, resolution: ${_this.resolution})';
}


}

/// @nodoc
abstract mixin class $VideoThumbnailCopyWith<$Res>  {
  factory $VideoThumbnailCopyWith(VideoThumbnail value, $Res Function(VideoThumbnail) _then) = _$VideoThumbnailCopyWithImpl;
@useResult
$Res call({
 String url, num? width, num? height, String? resolution
});




}
/// @nodoc
class _$VideoThumbnailCopyWithImpl<$Res>
    implements $VideoThumbnailCopyWith<$Res> {
  _$VideoThumbnailCopyWithImpl(this._self, this._then);

  final VideoThumbnail _self;
  final $Res Function(VideoThumbnail) _then;

/// Create a copy of VideoThumbnail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? url = null,Object? width = freezed,Object? height = freezed,Object? resolution = freezed,}) {
  return _then(VideoThumbnail(
url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,width: freezed == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as num?,height: freezed == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as num?,resolution: freezed == resolution ? _self.resolution : resolution // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [VideoThumbnail].
extension VideoThumbnailPatterns on VideoThumbnail {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VideoThumbnail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VideoThumbnail() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VideoThumbnail value)  $default,){
final _that = this;
switch (_that) {
case _VideoThumbnail():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VideoThumbnail value)?  $default,){
final _that = this;
switch (_that) {
case _VideoThumbnail() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String url,  num? width,  num? height,  String? resolution)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VideoThumbnail() when $default != null:
return $default(_that.url,_that.width,_that.height,_that.resolution);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String url,  num? width,  num? height,  String? resolution)  $default,) {final _that = this;
switch (_that) {
case _VideoThumbnail():
return $default(_that.url,_that.width,_that.height,_that.resolution);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String url,  num? width,  num? height,  String? resolution)?  $default,) {final _that = this;
switch (_that) {
case _VideoThumbnail() when $default != null:
return $default(_that.url,_that.width,_that.height,_that.resolution);case _:
  return null;

}
}

}

/// @nodoc


class _VideoThumbnail implements VideoThumbnail {
  const _VideoThumbnail({required this.url, this.width, this.height, this.resolution});
  

@override final  String url;
@override final  num? width;
@override final  num? height;
@override final  String? resolution;

/// Create a copy of VideoThumbnail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VideoThumbnailCopyWith<_VideoThumbnail> get copyWith => __$VideoThumbnailCopyWithImpl<_VideoThumbnail>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VideoThumbnail&&(identical(other.url, url) || other.url == url)&&(identical(other.width, width) || other.width == width)&&(identical(other.height, height) || other.height == height)&&(identical(other.resolution, resolution) || other.resolution == resolution));
}


@override
int get hashCode {
    return Object.hash(runtimeType,url,width,height,resolution);
}

@override
String toString() {
    return 'VideoThumbnail(url: $url, width: $width, height: $height, resolution: $resolution)';
}


}

/// @nodoc
abstract mixin class _$VideoThumbnailCopyWith<$Res> implements $VideoThumbnailCopyWith<$Res> {
  factory _$VideoThumbnailCopyWith(_VideoThumbnail value, $Res Function(_VideoThumbnail) _then) = __$VideoThumbnailCopyWithImpl;
@override @useResult
$Res call({
 String url, num? width, num? height, String? resolution
});




}
/// @nodoc
class __$VideoThumbnailCopyWithImpl<$Res>
    implements _$VideoThumbnailCopyWith<$Res> {
  __$VideoThumbnailCopyWithImpl(this._self, this._then);

  final _VideoThumbnail _self;
  final $Res Function(_VideoThumbnail) _then;

/// Create a copy of VideoThumbnail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? url = null,Object? width = freezed,Object? height = freezed,Object? resolution = freezed,}) {
  return _then(_VideoThumbnail(
url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,width: freezed == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as num?,height: freezed == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as num?,resolution: freezed == resolution ? _self.resolution : resolution // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$VideoFormat {

 String get url; String? get displayFormat; num? get quality; num? get width; num? get height; num? get aspectRatio; String? get resolution; num? get bytes;
/// Create a copy of VideoFormat
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VideoFormatCopyWith<VideoFormat> get copyWith => _$VideoFormatCopyWithImpl<VideoFormat>(this as VideoFormat, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as VideoFormat;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VideoFormat&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.displayFormat, _this.displayFormat) || other.displayFormat == _this.displayFormat)&&(identical(other.quality, _this.quality) || other.quality == _this.quality)&&(identical(other.width, _this.width) || other.width == _this.width)&&(identical(other.height, _this.height) || other.height == _this.height)&&(identical(other.aspectRatio, _this.aspectRatio) || other.aspectRatio == _this.aspectRatio)&&(identical(other.resolution, _this.resolution) || other.resolution == _this.resolution)&&(identical(other.bytes, _this.bytes) || other.bytes == _this.bytes));
}


@override
int get hashCode {
  final _this = this as VideoFormat;
  return Object.hash(runtimeType,_this.url,_this.displayFormat,_this.quality,_this.width,_this.height,_this.aspectRatio,_this.resolution,_this.bytes);
}

@override
String toString() {
  final _this = this as VideoFormat;
  return 'VideoFormat(url: ${_this.url}, displayFormat: ${_this.displayFormat}, quality: ${_this.quality}, width: ${_this.width}, height: ${_this.height}, aspectRatio: ${_this.aspectRatio}, resolution: ${_this.resolution}, bytes: ${_this.bytes})';
}


}

/// @nodoc
abstract mixin class $VideoFormatCopyWith<$Res>  {
  factory $VideoFormatCopyWith(VideoFormat value, $Res Function(VideoFormat) _then) = _$VideoFormatCopyWithImpl;
@useResult
$Res call({
 String url, String? displayFormat, num? quality, num? width, num? height, num? aspectRatio, String? resolution, num? bytes
});




}
/// @nodoc
class _$VideoFormatCopyWithImpl<$Res>
    implements $VideoFormatCopyWith<$Res> {
  _$VideoFormatCopyWithImpl(this._self, this._then);

  final VideoFormat _self;
  final $Res Function(VideoFormat) _then;

/// Create a copy of VideoFormat
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? url = null,Object? displayFormat = freezed,Object? quality = freezed,Object? width = freezed,Object? height = freezed,Object? aspectRatio = freezed,Object? resolution = freezed,Object? bytes = freezed,}) {
  return _then(VideoFormat(
url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,displayFormat: freezed == displayFormat ? _self.displayFormat : displayFormat // ignore: cast_nullable_to_non_nullable
as String?,quality: freezed == quality ? _self.quality : quality // ignore: cast_nullable_to_non_nullable
as num?,width: freezed == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as num?,height: freezed == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as num?,aspectRatio: freezed == aspectRatio ? _self.aspectRatio : aspectRatio // ignore: cast_nullable_to_non_nullable
as num?,resolution: freezed == resolution ? _self.resolution : resolution // ignore: cast_nullable_to_non_nullable
as String?,bytes: freezed == bytes ? _self.bytes : bytes // ignore: cast_nullable_to_non_nullable
as num?,
  ));
}

}


/// Adds pattern-matching-related methods to [VideoFormat].
extension VideoFormatPatterns on VideoFormat {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VideoFormat value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VideoFormat() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VideoFormat value)  $default,){
final _that = this;
switch (_that) {
case _VideoFormat():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VideoFormat value)?  $default,){
final _that = this;
switch (_that) {
case _VideoFormat() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String url,  String? displayFormat,  num? quality,  num? width,  num? height,  num? aspectRatio,  String? resolution,  num? bytes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VideoFormat() when $default != null:
return $default(_that.url,_that.displayFormat,_that.quality,_that.width,_that.height,_that.aspectRatio,_that.resolution,_that.bytes);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String url,  String? displayFormat,  num? quality,  num? width,  num? height,  num? aspectRatio,  String? resolution,  num? bytes)  $default,) {final _that = this;
switch (_that) {
case _VideoFormat():
return $default(_that.url,_that.displayFormat,_that.quality,_that.width,_that.height,_that.aspectRatio,_that.resolution,_that.bytes);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String url,  String? displayFormat,  num? quality,  num? width,  num? height,  num? aspectRatio,  String? resolution,  num? bytes)?  $default,) {final _that = this;
switch (_that) {
case _VideoFormat() when $default != null:
return $default(_that.url,_that.displayFormat,_that.quality,_that.width,_that.height,_that.aspectRatio,_that.resolution,_that.bytes);case _:
  return null;

}
}

}

/// @nodoc


class _VideoFormat implements VideoFormat {
  const _VideoFormat({required this.url, this.displayFormat, this.quality, this.width, this.height, this.aspectRatio, this.resolution, this.bytes});
  

@override final  String url;
@override final  String? displayFormat;
@override final  num? quality;
@override final  num? width;
@override final  num? height;
@override final  num? aspectRatio;
@override final  String? resolution;
@override final  num? bytes;

/// Create a copy of VideoFormat
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VideoFormatCopyWith<_VideoFormat> get copyWith => __$VideoFormatCopyWithImpl<_VideoFormat>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VideoFormat&&(identical(other.url, url) || other.url == url)&&(identical(other.displayFormat, displayFormat) || other.displayFormat == displayFormat)&&(identical(other.quality, quality) || other.quality == quality)&&(identical(other.width, width) || other.width == width)&&(identical(other.height, height) || other.height == height)&&(identical(other.aspectRatio, aspectRatio) || other.aspectRatio == aspectRatio)&&(identical(other.resolution, resolution) || other.resolution == resolution)&&(identical(other.bytes, bytes) || other.bytes == bytes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,url,displayFormat,quality,width,height,aspectRatio,resolution,bytes);
}

@override
String toString() {
    return 'VideoFormat(url: $url, displayFormat: $displayFormat, quality: $quality, width: $width, height: $height, aspectRatio: $aspectRatio, resolution: $resolution, bytes: $bytes)';
}


}

/// @nodoc
abstract mixin class _$VideoFormatCopyWith<$Res> implements $VideoFormatCopyWith<$Res> {
  factory _$VideoFormatCopyWith(_VideoFormat value, $Res Function(_VideoFormat) _then) = __$VideoFormatCopyWithImpl;
@override @useResult
$Res call({
 String url, String? displayFormat, num? quality, num? width, num? height, num? aspectRatio, String? resolution, num? bytes
});




}
/// @nodoc
class __$VideoFormatCopyWithImpl<$Res>
    implements _$VideoFormatCopyWith<$Res> {
  __$VideoFormatCopyWithImpl(this._self, this._then);

  final _VideoFormat _self;
  final $Res Function(_VideoFormat) _then;

/// Create a copy of VideoFormat
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? url = null,Object? displayFormat = freezed,Object? quality = freezed,Object? width = freezed,Object? height = freezed,Object? aspectRatio = freezed,Object? resolution = freezed,Object? bytes = freezed,}) {
  return _then(_VideoFormat(
url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,displayFormat: freezed == displayFormat ? _self.displayFormat : displayFormat // ignore: cast_nullable_to_non_nullable
as String?,quality: freezed == quality ? _self.quality : quality // ignore: cast_nullable_to_non_nullable
as num?,width: freezed == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as num?,height: freezed == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as num?,aspectRatio: freezed == aspectRatio ? _self.aspectRatio : aspectRatio // ignore: cast_nullable_to_non_nullable
as num?,resolution: freezed == resolution ? _self.resolution : resolution // ignore: cast_nullable_to_non_nullable
as String?,bytes: freezed == bytes ? _self.bytes : bytes // ignore: cast_nullable_to_non_nullable
as num?,
  ));
}


}

/// @nodoc
mixin _$VideoInfo {

 String get provider; String get title; String? get uploader; String? get uploaderId; String? get filename; DateTime? get uploadDate; num? get duration; List<VideoFormat> get formats; List<VideoThumbnail> get thumbnails;
/// Create a copy of VideoInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VideoInfoCopyWith<VideoInfo> get copyWith => _$VideoInfoCopyWithImpl<VideoInfo>(this as VideoInfo, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as VideoInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VideoInfo&&(identical(other.provider, _this.provider) || other.provider == _this.provider)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.uploader, _this.uploader) || other.uploader == _this.uploader)&&(identical(other.uploaderId, _this.uploaderId) || other.uploaderId == _this.uploaderId)&&(identical(other.filename, _this.filename) || other.filename == _this.filename)&&(identical(other.uploadDate, _this.uploadDate) || other.uploadDate == _this.uploadDate)&&(identical(other.duration, _this.duration) || other.duration == _this.duration)&&const DeepCollectionEquality().equals(other.formats, _this.formats)&&const DeepCollectionEquality().equals(other.thumbnails, _this.thumbnails));
}


@override
int get hashCode {
  final _this = this as VideoInfo;
  return Object.hash(runtimeType,_this.provider,_this.title,_this.uploader,_this.uploaderId,_this.filename,_this.uploadDate,_this.duration,const DeepCollectionEquality().hash(_this.formats),const DeepCollectionEquality().hash(_this.thumbnails));
}

@override
String toString() {
  final _this = this as VideoInfo;
  return 'VideoInfo(provider: ${_this.provider}, title: ${_this.title}, uploader: ${_this.uploader}, uploaderId: ${_this.uploaderId}, filename: ${_this.filename}, uploadDate: ${_this.uploadDate}, duration: ${_this.duration}, formats: ${_this.formats}, thumbnails: ${_this.thumbnails})';
}


}

/// @nodoc
abstract mixin class $VideoInfoCopyWith<$Res>  {
  factory $VideoInfoCopyWith(VideoInfo value, $Res Function(VideoInfo) _then) = _$VideoInfoCopyWithImpl;
@useResult
$Res call({
 String provider, String title, String? uploader, String? uploaderId, String? filename, DateTime? uploadDate, num? duration, List<VideoFormat> formats, List<VideoThumbnail> thumbnails
});




}
/// @nodoc
class _$VideoInfoCopyWithImpl<$Res>
    implements $VideoInfoCopyWith<$Res> {
  _$VideoInfoCopyWithImpl(this._self, this._then);

  final VideoInfo _self;
  final $Res Function(VideoInfo) _then;

/// Create a copy of VideoInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? provider = null,Object? title = null,Object? uploader = freezed,Object? uploaderId = freezed,Object? filename = freezed,Object? uploadDate = freezed,Object? duration = freezed,Object? formats = null,Object? thumbnails = null,}) {
  return _then(VideoInfo(
provider: null == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,uploader: freezed == uploader ? _self.uploader : uploader // ignore: cast_nullable_to_non_nullable
as String?,uploaderId: freezed == uploaderId ? _self.uploaderId : uploaderId // ignore: cast_nullable_to_non_nullable
as String?,filename: freezed == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String?,uploadDate: freezed == uploadDate ? _self.uploadDate : uploadDate // ignore: cast_nullable_to_non_nullable
as DateTime?,duration: freezed == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as num?,formats: null == formats ? _self.formats : formats // ignore: cast_nullable_to_non_nullable
as List<VideoFormat>,thumbnails: null == thumbnails ? _self.thumbnails : thumbnails // ignore: cast_nullable_to_non_nullable
as List<VideoThumbnail>,
  ));
}

}


/// Adds pattern-matching-related methods to [VideoInfo].
extension VideoInfoPatterns on VideoInfo {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VideoInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VideoInfo() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VideoInfo value)  $default,){
final _that = this;
switch (_that) {
case _VideoInfo():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VideoInfo value)?  $default,){
final _that = this;
switch (_that) {
case _VideoInfo() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String provider,  String title,  String? uploader,  String? uploaderId,  String? filename,  DateTime? uploadDate,  num? duration,  List<VideoFormat> formats,  List<VideoThumbnail> thumbnails)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VideoInfo() when $default != null:
return $default(_that.provider,_that.title,_that.uploader,_that.uploaderId,_that.filename,_that.uploadDate,_that.duration,_that.formats,_that.thumbnails);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String provider,  String title,  String? uploader,  String? uploaderId,  String? filename,  DateTime? uploadDate,  num? duration,  List<VideoFormat> formats,  List<VideoThumbnail> thumbnails)  $default,) {final _that = this;
switch (_that) {
case _VideoInfo():
return $default(_that.provider,_that.title,_that.uploader,_that.uploaderId,_that.filename,_that.uploadDate,_that.duration,_that.formats,_that.thumbnails);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String provider,  String title,  String? uploader,  String? uploaderId,  String? filename,  DateTime? uploadDate,  num? duration,  List<VideoFormat> formats,  List<VideoThumbnail> thumbnails)?  $default,) {final _that = this;
switch (_that) {
case _VideoInfo() when $default != null:
return $default(_that.provider,_that.title,_that.uploader,_that.uploaderId,_that.filename,_that.uploadDate,_that.duration,_that.formats,_that.thumbnails);case _:
  return null;

}
}

}

/// @nodoc


class _VideoInfo implements VideoInfo {
  const _VideoInfo({required this.provider, required this.title, this.uploader, this.uploaderId, this.filename, this.uploadDate, this.duration, required  List<VideoFormat> formats, required  List<VideoThumbnail> thumbnails}): _formats = formats,_thumbnails = thumbnails;
  

@override final  String provider;
@override final  String title;
@override final  String? uploader;
@override final  String? uploaderId;
@override final  String? filename;
@override final  DateTime? uploadDate;
@override final  num? duration;
 final  List<VideoFormat> _formats;
@override List<VideoFormat> get formats {
  if (_formats is EqualUnmodifiableListView) return _formats;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_formats);
}

 final  List<VideoThumbnail> _thumbnails;
@override List<VideoThumbnail> get thumbnails {
  if (_thumbnails is EqualUnmodifiableListView) return _thumbnails;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_thumbnails);
}


/// Create a copy of VideoInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VideoInfoCopyWith<_VideoInfo> get copyWith => __$VideoInfoCopyWithImpl<_VideoInfo>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VideoInfo&&(identical(other.provider, provider) || other.provider == provider)&&(identical(other.title, title) || other.title == title)&&(identical(other.uploader, uploader) || other.uploader == uploader)&&(identical(other.uploaderId, uploaderId) || other.uploaderId == uploaderId)&&(identical(other.filename, filename) || other.filename == filename)&&(identical(other.uploadDate, uploadDate) || other.uploadDate == uploadDate)&&(identical(other.duration, duration) || other.duration == duration)&&const DeepCollectionEquality().equals(other.formats, _formats)&&const DeepCollectionEquality().equals(other.thumbnails, _thumbnails));
}


@override
int get hashCode {
    return Object.hash(runtimeType,provider,title,uploader,uploaderId,filename,uploadDate,duration,const DeepCollectionEquality().hash(_formats),const DeepCollectionEquality().hash(_thumbnails));
}

@override
String toString() {
    return 'VideoInfo(provider: $provider, title: $title, uploader: $uploader, uploaderId: $uploaderId, filename: $filename, uploadDate: $uploadDate, duration: $duration, formats: $formats, thumbnails: $thumbnails)';
}


}

/// @nodoc
abstract mixin class _$VideoInfoCopyWith<$Res> implements $VideoInfoCopyWith<$Res> {
  factory _$VideoInfoCopyWith(_VideoInfo value, $Res Function(_VideoInfo) _then) = __$VideoInfoCopyWithImpl;
@override @useResult
$Res call({
 String provider, String title, String? uploader, String? uploaderId, String? filename, DateTime? uploadDate, num? duration, List<VideoFormat> formats, List<VideoThumbnail> thumbnails
});




}
/// @nodoc
class __$VideoInfoCopyWithImpl<$Res>
    implements _$VideoInfoCopyWith<$Res> {
  __$VideoInfoCopyWithImpl(this._self, this._then);

  final _VideoInfo _self;
  final $Res Function(_VideoInfo) _then;

/// Create a copy of VideoInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? provider = null,Object? title = null,Object? uploader = freezed,Object? uploaderId = freezed,Object? filename = freezed,Object? uploadDate = freezed,Object? duration = freezed,Object? formats = null,Object? thumbnails = null,}) {
  return _then(_VideoInfo(
provider: null == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,uploader: freezed == uploader ? _self.uploader : uploader // ignore: cast_nullable_to_non_nullable
as String?,uploaderId: freezed == uploaderId ? _self.uploaderId : uploaderId // ignore: cast_nullable_to_non_nullable
as String?,filename: freezed == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String?,uploadDate: freezed == uploadDate ? _self.uploadDate : uploadDate // ignore: cast_nullable_to_non_nullable
as DateTime?,duration: freezed == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as num?,formats: null == formats ? _self._formats : formats // ignore: cast_nullable_to_non_nullable
as List<VideoFormat>,thumbnails: null == thumbnails ? _self._thumbnails : thumbnails // ignore: cast_nullable_to_non_nullable
as List<VideoThumbnail>,
  ));
}


}

// dart format on
