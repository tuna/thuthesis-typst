= Conclusion

== Current Limitations

Although Typst has a powerful syntax and expressive capabilities, and its ecosystem is taking shape, it is still in a stage of rapid development, and the template itself has not yet been fully validated and iterated. Therefore, some problems and limitations remain, including but not limited to the following:

- The rendering of some fonts may differ across platforms. This problem also exists in Word and LaTeX, and Typst's OpenType support is still being improved. It is strongly recommended to configure and render according to the fonts of the school's official template;
- The document layout and style require some customization. The template's structure and interface design are partly modeled after the LaTeX template #link("https://github.com/tuna/thuthesis", underline[thuthesis]), and only English documentation comments are currently provided. In addition, limited by its user base, many designs are still being explored; suggestions for improvement are welcome;
- #strike[Equation lists cannot ignore appendix equations.] Since the school does not require a list of equations, this issue is set aside for now;
- Some details may differ from the Word / LaTeX templates. The layout design of this template is based mainly on the official Word template and past theses. However, because the Word template itself has many problems and different engines behave differently, complete consistency cannot be achieved;
- #strike[Multiple bibliography sources are not supported;] multiple bibliography instances are not supported. In theory, this could be solved with the #link("https://typst.app/universe/package/alexandria", underline[alexandria]) package, but it has not been adopted because the relevant official Typst development is in progress. Considering that a single bibliography instance does not seriously affect thesis editing, references in appendices are currently handled somewhat crudely; you can understand this as not implementing a bibliography style with bidirectional links. This is mainly because references on the achievement page are generally not cited in the main text. Therefore, if you need to link references in an appendix, you may need to manually cite the corresponding references with the `cite` function or manage the numbered links manually.
- ……

In addition, because the official Word template also has many problems and many matters are not fully specified in the regulations or are handled rather loosely, some layout differences are reasonable.

For more discussion of Chinese typesetting issues and details in Typst, see the #link("https://gap.zhtyp.art/", underline[clreq documentation]) provided by the community.

== License

*This template is open-sourced under the MIT license. You may use, modify, and distribute it freely, but the original copyright notice must be retained, and the author assumes no liability for any use of this template.* The open-source repository is currently hosted only on GitHub at #underline(link("https://github.com/tuna/thuthesis-typst")); the Tsinghua University emblem and name graphics used on the cover are taken from the #link("https://vi.tsinghua.edu.cn/", underline[Tsinghua University Visual Identity System]) and are used only for producing thesis covers. The project maintainers have not modified them and have not redistributed the cover other than as part of the template itself. In writing the template example document, we referred to many thesis regulations from recent years and used some of their content and images as examples; the copyright belongs to the respective authors, and they are used only in this example document. Finally, if you have any questions, please discuss them in the GitHub repository or send an email to #underline(link("mailto:2210227279@qq.com")).
